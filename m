From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: support proper networking in user session
Date: Mon, 24 Jun 2019 03:24:11 +0000
Message-ID: <53204.rc296541701@nixpkgs.nixlore.dev>
In-Reply-To: <53204.patch.28563ef5cb83@nixpkgs.nixlore.dev>
References: <53204@nixpkgs.nixlore.dev> <53204.patch.28563ef5cb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53204#discussion_r296541701
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -23,6 +23,9 @@ let
>      ''}
>      ${cfg.qemuVerbatimConfig}
>    '';
> +  dir = "/var/lib/${dirName}";
> +  dirName = "libvirt";

I'm sure I replied to this earlier. but clearly not. 

I'm always having a hard time guessing when it's ```libvirt``` and when it's ```libvirtd```, so I thought to simply make things easier for the next person by moving into a variable.
