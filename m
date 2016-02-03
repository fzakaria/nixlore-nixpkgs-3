From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 03 Feb 2016 17:35:11 +0000
Message-ID: <8247.c179364714@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-179364714
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_This is a small memo to understand how apps work with ssl files.
Obviously, the memo got bigger than expected :-)_

Nix and NixOS are missing strong guidelines on how to find and manage the default trust store.
That store is the place where all the trusted root certificates are stored.

Due to this confusion, several issues were raised on this mailing list and on GitHub.

These issues concern
- NixOS: Programs working well in the shell, but failing within systemd units (services).
- Nix, without NixOS: Inconsistent certificate validity between applications in the nix store and "native" applications.

These issues arises because there is no consensus on where to find the default, system-wide trusted certificates.
This confusion affects all the distros likewise, and is not specific to Nix.

There are four ways that applications can use to locate the default trust database:
1. Trust the default location provided by their security library.
   OpenSSL has `--openssldir` and `$SSL_CERT_FILE`, GnuTLS has `--with-default-trust-store-file`, etc.
   
   For example, ArchLinux compiles OpenSSL with `--openssldir=/etc/ssl`, and provides `"/etc/ssl/cert.pem"` in the package `ca-certificates-utils` required by its base environment.
   Most linux distros will pick a trust store location and configure their packages to default to it.
   This default location is however not the same for everyone.
2. By looking at a set of common locations, like `/etc/ssl/certs/ca-certificates.crt`, `/etc/ssl/certs/ca-bundle.crt`, `/etc/pki/tls/certs/ca-bundle.crt`, etc.
   These paths are also provisioned by NixOS in the hope to catch programs looking for them.
3. Ask for and/or receive an explicit path, either using the environment or command line arguments.
   (OpenSSL honors `-CAfile`, curl has `--cacert`, etc.)
4. Ship its own trust store. (This is the case with Python's requests module and with Firefox for example.)

Most distros try to configure and patch the programs that use certificates to use their main trust store.
Nix however cannot provide packages with an hardcoded default store because nix packages are used on many different distros and even different systems.
On these systems, nix-profile.sh (installed in `"~/.nix-profile/etc/profile.d/nix.sh"`)
tries to find the location of the system-wide trust store (using method 2. above), and configures SSL_CERT_FILE accordingly.

``` bash
# Excerpt from nix-profile.sh.in :
# Set $SSL_CERT_FILE so that Nixpkgs applications like curl work.
if [ -e /etc/ssl/certs/ca-certificates.crt ]; then # NixOS, Ubuntu, Debian, Gentoo, Arch
    export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
elif [ -e /etc/ssl/certs/ca-bundle.crt ]; then # Old NixOS 
    export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt 
elif [ -e /etc/pki/tls/certs/ca-bundle.crt ]; then # Fedora, CentOS 
    export SSL_CERT_FILE=/etc/pki/tls/certs/ca-bundle.crt 
elif [ -e "$NIX_LINK/etc/ssl/certs/ca-bundle.crt" ]; then # fall back to cacert in Nix profile
    export SSL_CERT_FILE="$NIX_LINK/etc/ssl/certs/ca-bundle.crt"
elif [ -e "$NIX_LINK/etc/ca-bundle.crt" ]; then # old cacert in Nix profile 
    export SSL_CERT_FILE="$NIX_LINK/etc/ca-bundle.crt"
fi
```

This is extremely important for Nix itself to work properly as derivations and nix archives are downloaded using HTTPS.
By setting this environment variable which overrides the default location used by OpenSSL, Nix ensures that programs like cURL will be able to download archives securely.
We need standardization to avoid inconsistencies between applications
(why does curl fail on https://XXX.YY's certificate while firefox works flawlessy?)
and to provide a single location to update in case of issues with the root CA's. 

As this variable only affects OpenSSL, the other security libraries and applications are left guessing for the right path to use and often fail.
They are unaware of SSL_CERT_FILE, and nix cannot compile them with a default trust store because there is no global sane value.
Therefore, nixpkgs sometimes merges patches that add support for SSL_CERT_FILE in crypto libraries.

On NixOS, the situation is completely reversed.
We have full control over the environment of the packages, and we know where the certificates are located.
We could even compile the packages to depend on cacert (the derivation providing the default trusted certificates).

However, making derivations depend on cacert is not a good idea because
1. NixOS is terrible at managing security updates.
   If one certificate needs to be revoked, then all the packages would require a rebuild.
2. Users would need to override the cacert package to provide custom trusted certificates,
   and hit the same mass rebuild issue.

For these reasons NixOS uses the path `"/etc/ssl/certs/ca-certificates.crt"` as the system's default trust store.
This path (as well as other common paths) is provisioned by the `security/ca.nix` module using files from the `cacert` derivation.
To ensure that packages find and use this path, NixOS exports SSL_CERT_FILE in the global environment.

However, this global environment is not available to systemd units, which is the reason why so many users hit the mailing list with the issue of a command working perfectly well in their shell and failing when started in a unit.
This situation is clearly a failure of NixOS and the Nix model where a derivation should "always work the same".
The easy fix on NixOS would be to add SSL_CERT_FILE to systemd.globalEnvironment, and have that variable added to all the systemd units.
The biggest downside is that changing (and adding) this variable will require a restart of all the units, even the ones not requiring that environment variable.

Now, on NixOS we do not need the flexibility to change the trust store, because we "know" that it will be `"/etc/ssl/certs/ca-certificates.crt"`.

My proposal is therefore to **make all the crypto libraries look for a default trust database in `$SSL_CERT_FILE` when defined, and in `"/etc/ssl/certs/ca-certificates.crt"` when not** .
This way, NixOS would work flawlessly without defining SSL_CERT_FILE, because all the derivations would default on the right path.
And all the other Nix users would have the best experience by just setting SSL_CERT_FILE to the right location, or relying on `"~/.nix-profile/etc/profile.d/nix.sh"` to do it for them.

This proposal requires subtle patches to nixpkgs.
We need all the packages that provide a default store to default to `"~/.nix-profile/etc/profile.d/nix.sh"`.
We should not however patch the packages that get their default store from another lib.

As an example, git needs no patching, because it relies on the default trust store provided by libcurl.
cURL however requires fixing, because it does not rely on the default trust store provided by openssl or its other backends.

The current `lwp-protocol-https-cert-file.patch` applied on the corresponding perl module fixes a non-issue:

``` diff
Use $SSL_CERT_FILE to get the CA certificates.

diff -ru -x '*~' LWP-Protocol-https-6.02-orig/lib/LWP/Protocol/https.pm LWP-Protocol-https-6.02/lib/LWP/Protocol/https.pm
--- LWP-Protocol-https-6.02-orig/lib/LWP/Protocol/https.pm  2011-03-27 13:54:01.000000000 +0200
+++ LWP-Protocol-https-6.02/lib/LWP/Protocol/https.pm   2011-10-07 13:23:41.398628375 +0200
@@ -21,6 +21,11 @@
     }
     if ($ssl_opts{SSL_verify_mode}) {
    unless (exists $ssl_opts{SSL_ca_file} || exists $ssl_opts{SSL_ca_path}) {
+            if (defined $ENV{'SSL_CERT_FILE'}) {
+                $ssl_opts{SSL_ca_file} = $ENV{'SSL_CERT_FILE'};
+            }
+        }
+   unless (exists $ssl_opts{SSL_ca_file} || exists $ssl_opts{SSL_ca_path}) {
        eval {
        require Mozilla::CA;
        };
```

In this case, the Perl module does not rely on any default trust store, and requires the `Mozilla::CA` module when none is provided explicitly.
This patch changes the behavior of the Perl module. Any user of that module should provide a trust store explicitly or also depend on `Mozilla::CA`.

Finally, we may want to patch derivations providing their own trust store to use the system one, or not.
How can we ensure that the packages honor the default trust store if Firefox, Python's request module or Perl's Mozilla::CA bundle their own trusted certificates ?
Is this a security issue ?
