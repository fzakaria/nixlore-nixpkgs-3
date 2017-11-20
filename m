From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeePass does not work with TLSv1.2
Date: Mon, 20 Nov 2017 11:22:26 +0000
Message-ID: <31859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31859
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

KeePass is run with the rather ancient Mono 4.0.4.4 which supports TLSv1.0 only. Servers are starting to disallow that TLS version which breaks KeePass's synchronization feature.

Possible solutions:
 - change the default `mono` to something more recent (apparently TLSv1.2 support was added in [Mono 4.8.0](http://www.mono-project.com/docs/about-mono/releases/4.8.0/)?)
 - allow changing Mono version in `buildDotnetPackage`
 - continue building with Mono 4.0.4.4, but run KeePass.exe with Mono 5.0 instead

### Steps to reproduce

Try to use KeePass's synchronization feature with a HTTPS server that doesn't allow TLSv1.0.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.12.13, NixOS, 18.03pre120540.b8f7027360 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - channels(lukas): `"stable-17.03.1463.81fceb2554"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

 cc @amorsillo @obadz @joncojonathan @jraygauthier (keepass maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31859
