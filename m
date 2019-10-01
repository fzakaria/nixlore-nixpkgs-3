From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock-fancy crashes if busybox is installed
Date: Tue, 01 Oct 2019 09:35:48 +0000
Message-ID: <70162.c536954899@nixpkgs.nixlore.dev>
In-Reply-To: <70162@nixpkgs.nixlore.dev>
References: <70162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70162#issuecomment-536954899
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why you need `busybox` installed on nixos, but the issue appears to be that `busybox` `mktemp` doesn't accept `--suffix`.
To prevent this we could hardcode 
* https://github.com/meskarune/i3lock-fancy/blob/1734f7752f1a323508584ccaef0a946f2feec1bd/i3lock-fancy#L10

to the specific `mktemp` nix store path.
