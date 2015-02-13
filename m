From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Fri, 13 Feb 2015 14:04:44 +0000
Message-ID: <5492.c74257683@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-74257683
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just tripped on this.

NixOS's `strongSwan` module needs to use `modprobe` so it [puts](https://github.com/NixOS/nixpkgs/blob/4bb1e611a2ac12ceb309566e44a172149aeb7539/nixos/modules/services/networking/strongswan.nix#L121) `kmod` in the `PATH`. I noticed errors in the journal saying that certain kernel modules weren't loaded. When I replaced `kmod` with `config.system.sbin.modprobe` the errors disappeared.
