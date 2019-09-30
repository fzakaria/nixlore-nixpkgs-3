From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/cmt: Update error message when enabling cmt and plasma5
Date: Mon, 30 Sep 2019 08:19:50 +0000
Message-ID: <70047.rc329457079@nixpkgs.nixlore.dev>
In-Reply-To: <70047.rc329403323@nixpkgs.nixlore.dev>
References: <70047@nixpkgs.nixlore.dev> <70047.rc329403323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70047#discussion_r329457079
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -30,6 +30,7 @@ in {
>  
>    config = mkIf cfg.enable {
>  
> +    services.xserver.libinput.enable = false; #plasma5.nix enables libinput by default which is incompatible with cmt.nix

Sure that could also work.
