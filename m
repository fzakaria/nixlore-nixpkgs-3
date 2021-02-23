From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Tue, 23 Feb 2021 01:16:24 +0000
Message-ID: <77383.rc580706022@nixpkgs.nixlore.dev>
In-Reply-To: <77383.rc580460867@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.rc580460867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r580706022
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/loolwsd/default.nix b/nixos/modules/services/web-apps/loolwsd/default.nix
> @@ -0,0 +1,245 @@
> [...]
> +    "ssl.enable" = false;
> +    "ssl.termination" = true;
> +    "logging.level" = "information";
> +    "logging.anonymize.anonymize_user_data" = true;
> +    # LO treats allowed_languages as a list of prefixes, by taking the first two letters we
> +    # should be able to avoid mismatches of package name with the corresponding locale name
> +    "allowed_languages" = concatMapStringsSep " " (builtins.substring 0 2) cfg.dictionaries;
> +  } // cfg.settings;

I sent a PR to implement this here:  otevrenamesta/nixpkgs#1
