From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kill SSL_CERT_FILE (aka fix openssl/curl config)
Date: Mon, 01 Feb 2016 18:06:28 +0000
Message-ID: <12748.c178102196@nixpkgs.nixlore.dev>
In-Reply-To: <12748@nixpkgs.nixlore.dev>
References: <12748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12748#issuecomment-178102196
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comment about changing the config is mostly about darwin indeed, because @zimbatm mentioned "issues" on darwin (https://github.com/NixOS/nixpkgs/issues/8486#issuecomment-172354738) with respect to SSL_CERT_FILE (@zimbatm, would you mind to elaborate ?), and because it may be better to have no configured default path than a security-related symlink pointing to a nonexistent path.

SSL_CERT_FILE is still available if you want to override the default location for openssl, just as the '--cacert' option to curl, the '-CAfile' option to openssl, the '--ca-certificate' option to wget, etc.

However what you suggest is, on top of the default location configured in the binaries themselves, to make all these executables honour the SSL_CERT_FILE env variable.
This is indeed the best way to support non-nixos systems as just one environment variable would allow to ensure that all the nix packages to work consistently even if /etc/ssl/certs/ca-certificates.cert is missing. We should set that variable correctly in '.nix-profile/etc/profile.d/nix.sh' and voilà :-).
May i suggest to give that variable a different name, as SSL_CERT_FILE sounds very specific to openssl ? Maybe NIX_CERT_FILE ?

So, fixing the default path fixes nixos services, and using NIX_CERT_FILE fixes non-nixos distros. I think we need both mechanisms.
However, this requires some extra work, outlined by your comment at https://github.com/NixOS/nixpkgs/pull/8121/files#diff-cff75ddd8906caa1da857c27ce0a660a. There is often only one degree of liberty to setup custom paths.

Do we agree on the following priority order (from low to high precedence):
- (lowest) Default configured path (/etc/ssl/certs/ca-certificates.crt if stdenv.isLinux, possibly not set otherwise.)
- NIX_CERT_FILE
- (highest) custom overriding settings like SSL_CERT_FILE or command line options.

To be "Nix-way compliant", a derivation would then need to default to /etc/ssl/certs/ca-certificates.crt _and_ honour NIX_CERT_FILE.
@vcunat do you agree with this ?

I still think that the default path (/etc/ssl/certs/ca-certificates.crt) should be defined in stdenv, according to the platform/architecture, but independently of the usage of NixOS.

---

On the other hand, if we agree that /etc/ssl/certs/ca-certificates.crt is stable enough and will not change in the long run, we can add it to systemd.globalEnvironment.
This removes the need to setup a default location in the binaries, and we could focus on fixing packages to honour NIX_CERT_FILE.
This has already been described in #8486, and has the issue that in grows the global dependencies.
