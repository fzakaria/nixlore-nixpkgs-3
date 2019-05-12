From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: handle emulatedSystems
Date: Sun, 12 May 2019 19:17:11 +0000
Message-ID: <61257.c491621461@nixpkgs.nixlore.dev>
In-Reply-To: <61257@nixpkgs.nixlore.dev>
References: <61257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61257#issuecomment-491621461
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build some armv7l-linux binaries with:
```
boot.binfmt.emulatedSystems = [ "armv7l-linux" ];
```
and
```
nix-build '<nixpkgs>' -A hello --argstr system armv7l-linux
```
