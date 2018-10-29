From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 01:57:29 +0000
Message-ID: <49228.rc228779708@nixpkgs.nixlore.dev>
In-Reply-To: <49228.rc228766338@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev> <49228.rc228766338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#discussion_r228779708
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

There is no alternate package for the time being. However, I know I would personally use an alternate package (unreleased version), and I went on the `services.opensmtpd.package` precedent.

Also, I personally think that overlays are not really pleasant to use, and NUR packages are a much cleaner way of handling package changes, but a NUR package would require a local overlay to set it up with this module if the option was absent, so…
