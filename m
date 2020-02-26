From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Wed, 26 Feb 2020 04:52:02 +0000
Message-ID: <81087.rc384273772@nixpkgs.nixlore.dev>
In-Reply-To: <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev> <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#discussion_r384273772
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -45,77 +34,37 @@ in
> [...]
> -
> -      tlp-sleep = {
> -        description = "TLP suspend/resume";
> -
> -        wantedBy = [ "sleep.target" ];
> -        before = [ "sleep.target" ];
> +    environment.etc = {
> +      "tlp.conf".source = extraConfig;

I believe you want this from `cfg.extraConfig`? eval failed
