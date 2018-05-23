From: "desttinghim" <desttinghim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haxe + OpenFl Could not initialize SDL: No available video device.
Date: Wed, 23 May 2018 04:26:57 +0000
Message-ID: <40964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40964
X-GitHub-Login: desttinghim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to do some basic development work with Haxe and OpenFl. I can get OpenFl projects and samples to compile, but I can't get them to run. I get this error:
```
Could not initialize SDL: No available video device.
Could not create SDL window: No available video device.
Could not create SDL renderer: Invalid window.
```
I asked about this on the [OpenFl forums](http://community.openfl.org/t/could-not-initialize-sdl-no-available-video-device/10503). I found I didn't quite have all the libraries installed, so I installed them. The libraries in question are `libX11`, `libXext`, `libXinerama`, `libXi` and `libxrandr`. Installing these libraries did not seem to help.

I then asked on the #nixos irc channel and was guided to set `LD_DEBUG=libs` in the environment. [This was the output.](https://pastebin.com/hYJyAivY)

Looking at the printout, it looks like ld is unable to find the libraries I had installed, and it looked in the wrong places. I am not sure how to coerce ld into looking for the libraries in the correct locations.

### Steps to reproduce

```
nix-env -iA nixos.haxe
haxelib install openfl
haxelib run openfl setup
haxelib run openfl create HelloTriangle
haxelib run openfl test linux
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.40, NixOS, 18.03.132336.ef74cafd3e5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132336.ef74cafd3e5, nixos-unstable-18.09pre140099.f53d22edd68"`
 - channels(desttinghim): `"nixpkgs-18.09pre140705.090b7cc8f1b, nixos-18.03-18.03.132405.ee80654b526"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40964
