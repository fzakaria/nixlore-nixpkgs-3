From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 01:41:05 +0000
Message-ID: <31872.rc155687435@nixpkgs.nixlore.dev>
In-Reply-To: <31872.patch.5a794a4abc79@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev> <31872.patch.5a794a4abc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#discussion_r155687435
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
> @@ -0,0 +1,129 @@
> [...]
> +        default = "shiny";
> +        description = "User to run Shiny Server as";
> +      };
> +
> +      siteDir = mkOption {
> +        type = types.path;
> +        default = "${cfg.package}/shiny-server/samples";
> +        defaultText = ''''${cfg.package}/shiny-server/samples'';

let's just use `"`s here instead of the unneeded `''`s.
