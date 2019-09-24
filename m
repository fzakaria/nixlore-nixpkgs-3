From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Tue, 24 Sep 2019 10:40:24 +0000
Message-ID: <69342.rc327544379@nixpkgs.nixlore.dev>
In-Reply-To: <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev> <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#discussion_r327544379
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -233,15 +213,24 @@ in {
> [...]
> -          ${cfg.phpfpmProcessManagerConfig}
> +        user = "${user}";
> +        phpOptions = ''
> +          error_log = 'stderr'
> +          log_errors = on
>          '';
> +        settings = mapAttrs (name: mkDefault) {
> +          "listen.owner" = "${socketOwner}";

`= "${socketOwner}";` -> `= socketOwner;`
