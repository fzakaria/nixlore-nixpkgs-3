From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sat, 28 Jul 2018 10:04:45 +0000
Message-ID: <44168.c408596701@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408596701
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will regress closure sizes since now anything in `systemPackages` will install the dev outputs and other pointless stuff.

Regarding #44144, compiling outside nix-shell isn't really supported anyway.

As for having manpages installed by `nix-env`, I think nix-env should call into Nixpkgs `buildEnv` (or some new dedicated custom function) to decide what outputs to install. That way you could e.g. disable installation of manpages or info pages based on `~/.nixpkgs/.config.nix`.
