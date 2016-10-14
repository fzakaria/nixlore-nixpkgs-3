From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Fri, 14 Oct 2016 09:43:22 +0000
Message-ID: <8247.c253755606@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-253755606
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to bring up an issue when the user has custom root certificates installed. My setup is NixOS with extra certificates defined by `security.pki.certificates` config option.

### Issue

There are two certificate bundles that are currently used in Nixpkgs:
- `${cacert}/etc/ssl/certs/ca-bundle.crt`
- `/etc/ssl/certs/ca-certificates.crt`

Find usages:

``` bash
[~/projects/nixos/nixpkgs]$ nix-shell -p ag --run 'ag /etc/ssl/certs/ca-bundle.crt pkgs'
[~/projects/nixos/nixpkgs]$ nix-shell -p ag --run 'ag /etc/ssl/certs/ca-certificates.crt pkgs'
```

The problem with the first, `${cacert}/etc/ssl/certs/ca-bundle.crt` is that it doesn't contain extra certificates defined by NixOS config option [security.pki.certificates](/nixos/modules/security/ca.nix). Currently they are assembled under the [/etc/ssl/certs/ca-certificates.crt](https://github.com/NixOS/nixpkgs/blob/027efec8798547c0e8cff7861680f9b95732c12d/nixos/modules/security/ca.nix#L84) bundle.

The second approach, constant `/etc/ssl/certs/ca-certificates.crt` works perfectly with NixOS, but could have issues with Nix systems that use a different file for bundled certificates.

I experience problems with packages that use `cacert` bundle, `${cacert}/etc/ssl/certs/ca-bundle.crt`, `jdk` and `cargo` in particular. I need to add `postInstall` step to `openjdk8` package to reinstall correct certificates from `/etc/ssl/certs/ca-certificates.crt`. Wrapped `cargo` executable causes #8872 issue because of wrong certs file, but works fine unwrapped.

Proposed solution with managed bundle under the `/nix` directory should fix the issue.
