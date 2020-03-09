From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 12:26:58 +0000
Message-ID: <82137.rc389628008@nixpkgs.nixlore.dev>
In-Reply-To: <82137.rc389620069@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.rc389620069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389628008
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +  cmd = "${pkgs.jre_headless}/bin/java -jar ${cfg.package}/webapps/gerrit-${cfg.package.version}.war";
> +
> +  mkPluginSectionName = plugin: ''plugin "${escape [ "\"" ] plugin}"'';
> +
> +  settingsFile = pkgs.writeText "gerrit.config" ''
> +    ${generators.toINI {} cfg.settings}
> +    ${generators.toINI { mkSectionName = mkPluginSectionName; } cfg.pluginSettings}
> +  '';

That would be neat, but this might be a conversation for #75584.
