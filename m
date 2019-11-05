From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Tue, 05 Nov 2019 07:37:40 +0000
Message-ID: <68780.c549700216@nixpkgs.nixlore.dev>
In-Reply-To: <68780@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#issuecomment-549700216
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only case where this could help is if _every_ downstream project that links against the package will also have to link against the dependency directly. An example of where we do need propagated inputs are python packages, unlike shared libraries all the dependencies need to be available in PYTHONPATH there, not just direct dependencies of the package.

Here's an example of what nix figures out automatically, based on what binaries and libraries link against during the build.

```
$ nix why-depends -f . openconnect openssl.out
/nix/store/siqwim1myqy03mr7h9yi75yb1vnj7mi8-openconnect-8.05
╚═══bin/openconnect: ….h.............8...8./nix/store/lvcx6lyi99lb8xz91qzviy7m499hq1vn-gnutls-3.6.9/lib/libg
    => /nix/store/lvcx6lyi99lb8xz91qzviy7m499hq1vn-gnutls-3.6.9
    ╚═══lib/libgnutls-dane.0.dylib: ….p.................../nix/store/9yynz4296xn6xc1jqxc6z95f3h2nr7cw-unboun
        => /nix/store/9yynz4296xn6xc1jqxc6z95f3h2nr7cw-unbound-1.9.3-lib
        ╚═══lib/libunbound.8.dylib: ….h.................../nix/store/iwimdjfsf037k9abgnvqpcafv893wf2n-openss
            => /nix/store/iwimdjfsf037k9abgnvqpcafv893wf2n-openssl-1.1.1d
```
