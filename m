From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 13:50:19 +0000
Message-ID: <49228.rc228931910@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766338@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228931910
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
> @@ -0,0 +1,226 @@
> [...]
> +      };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.rss2email;
> +        defaultText = "pkgs.rss2email";
> +        description = "The rss2email package to use.";
> +      };

Well… I'm not of the same opinion, thinking that 600 options is basically nothing compared to the one-option-per-upstream-option vs. one-option-per-upstream-file, but let's agree to disagree :) I'm removing this option, as the usual behavior in NixOS appears to be not to have the `package` option.
