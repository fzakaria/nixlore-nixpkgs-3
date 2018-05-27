From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Sun, 27 May 2018 11:56:34 +0000
Message-ID: <34886.rc191074331@nixpkgs.nixlore.dev>
In-Reply-To: <34886.patch.e9ff80d24a14@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev> <34886.patch.e9ff80d24a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r191074331
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/morty.nix b/nixos/modules/services/networking/morty.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  ###### Service definition
> +
> +  config = mkIf config.services.morty.enable {
> +
> +    users.extraUsers.morty =
> +      { uid = config.ids.uids.morty;

Eval error here & below. Just leave unspecified to have ids dynamically allocated.
