From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Sun, 16 Jul 2017 15:49:06 +0000
Message-ID: <27065.c315617840@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-315617840
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I actually just found out that setting
```
nix.nixPath = [ 
  "nixpkgs=https://nixos.org/channels/nixos-17.03/nixexprs.tar.xz" 
  "nixpkgs-overlays=https://github.com/knedlsepp/nixpkgs-overlays/archive/master.tar.gz" ];
```
Doesn't really do what I was hoping: I thought this would always download the most current version of the `nixpkgs-overlays`-tarball, but instead this is only done after every `nix-collect-garbage`
