From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 13:07:33 +0000
Message-ID: <53416.rc251235658@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245869386@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245869386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235658
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +            "/rest/".proxyPass = "http://funkwhale-api/api/subsonic/rest/";
> +            "/.well-known/".proxyPass = "http://funkwhale-api/.well-known/";
> +            "/media/".alias = "${cfg.api.media_root}/";
> +            "/_protected/media" = {
> +              extraConfig = ''
> +                internal;
> +              '';
> +              alias = "${cfg.api.media_root}";

fixed
