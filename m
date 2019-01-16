From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] discord: 0.0.5 -> 0.0.8 [backport to release-18.09]
Date: Wed, 16 Jan 2019 06:34:50 +0000
Message-ID: <54018.c454668466@nixpkgs.nixlore.dev>
In-Reply-To: <54018@nixpkgs.nixlore.dev>
References: <54018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54018#issuecomment-454668466
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing release-18.09 will also be just fine if I do a full system rebuild based off of it, will try that tonight and report back.

I'd recommend building a vm like
```
NIX_PATH=nixpkgs=**path to nixpkgs checkout**:nixos-config="$PWD"/configuration.nix nixos-rebuild build-vm
```
