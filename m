From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell cannot coerce a set to a string
Date: Sat, 08 Apr 2017 08:12:16 +0000
Message-ID: <24726.c292702967@nixpkgs.nixlore.dev>
In-Reply-To: <24726@nixpkgs.nixlore.dev>
References: <24726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24726#issuecomment-292702967
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are old, outdated docs that were an experiment of mine. I've removed them now.

Please see the official Nixpkgs manual instead
https://nixos.org/nixpkgs/manual/

Furthermore, read the examples carefully. The expression you refer to is for when its used with `nix-build`. When you want to use `nix-shell`, you need to add a little bit more:
```
with import {};

(python.buildEnv.override {
    extraLibs = [ pkgs.pythonPackages.pyramid ];
    ignoreCollisions = true;
}).env
```
