From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 14:54:54 +0000
Message-ID: <8247.c305212340@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305212340
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, should the $NIX_SSL_CERT_FILE logic kick in only on non-NixOS? You are saying, this is an override of the default location, but right now this override is used unconditionally. Do we expect the user to set it manually (and are going to remove this logic from the profile script)?

No, the override is not used on NixOS. On NixOS, NIX_SSL_CERT_FILE is unset, and the default path /etc/ssl/certs/ca-certificates.crt is populated with the right symlink. See

```
$ readlinks /etc/ssl/certs/ca-bundle.crt 
/etc/ssl/certs/ca-bundle.crt
/etc/static/ssl/certs/ca-bundle.crt
/nix/store/5wv7p63ybssz0siyf51fk17q2fnj547m-etc/etc/ssl/certs/ca-bundle.crt
/nix/store/csv151bnq52hvir5yhv81rqg1yaj2qhs-ca-certificates.crt

cat $nixpkgs/nixos/modules/security/ca.nix
    [...]
    # NixOS canonical location + Debian/Ubuntu/Arch/Gentoo compatibility.
    environment.etc."ssl/certs/ca-certificates.crt".source = caCertificates;
    [...]
```
