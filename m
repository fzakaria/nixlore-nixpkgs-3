From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prosody 0.10.0
Date: Thu, 22 Mar 2018 13:12:18 +0000
Message-ID: <32960.rc176413410@nixpkgs.nixlore.dev>
In-Reply-To: <32960.rc176357117@nixpkgs.nixlore.dev>
References: <32960@nixpkgs.nixlore.dev> <32960.rc176357117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32960#discussion_r176413410
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -255,37 +417,47 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    environment.systemPackages = [ pkgs.prosody ];
> +    environment.systemPackages = [ cfg.package ];
>  
>      environment.etc."prosody/prosody.cfg.lua".text = ''

We would have to create a specially wrapped prosodyctl then, so :-1:
