From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm64: no go (golang is not supported)
Date: Thu, 28 Sep 2017 12:31:10 +0000
Message-ID: <24878.c332821412@nixpkgs.nixlore.dev>
In-Reply-To: <24878@nixpkgs.nixlore.dev>
References: <24878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24878#issuecomment-332821412
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error:
```
$ sudo nixos-rebuild switch --show-trace
...
while evaluating the attribute ‘value’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/types.nix:209:55:
while evaluating the attribute ‘ExecStart’ at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/networking/syncthing.nix:137:11:
while evaluating the attribute ‘buildInputs’ of the derivation ‘syncthing-0.14.38’ at /nix/store/xzikn5p1lf765y9qqkmv3bkcdi8rfbsk-nixos-18.03pre116572.9824ca6975/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘GOARCH’ of the derivation ‘go-1.9’ at /nix/store/xzikn5p1lf765y9qqkmv3bkcdi8rfbsk-nixos-18.03pre116572.9824ca6975/nixos/pkgs/stdenv/generic/make-derivation.nix:98:11:
Unsupported system

$ uname -m
aarch64
```

Is it possible to use syncthing with Go 1.8 until the 1.9 migration is done?
