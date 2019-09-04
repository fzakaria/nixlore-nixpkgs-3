From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 09:36:01 +0000
Message-ID: <65397.rc320665159@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r320665159
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,601 @@
> [...]
> +          webLocation = mkOption {
> +            type = str;
> +            default = "/";
> +            example = "/sympa";
> +            description = "URL path part of the web interface.";
> +          };
> +          settings = mkOption {
> +            type = attrsOf (either (either str int) bool);

Since https://github.com/NixOS/nixpkgs/pull/65728 you can use `attrsOf (oneOf [ str int bool ])`, also for the other `settings` options
