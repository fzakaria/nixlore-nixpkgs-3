From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Thu, 01 Aug 2019 16:06:17 +0000
Message-ID: <65397.rc309778490@nixpkgs.nixlore.dev>
In-Reply-To: <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.patch.097ab90850d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r309778490
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +      listmaster = concatStringsSep "," cfg.listMasters;
> +      lang       = cfg.lang;
> +
> +      home       = "${dataDir}/list_data";
> +      arc_path   = "${dataDir}/arc";
> +      bounce_path = "${dataDir}/bounce";
> +
> +      sendmail = "/run/wrappers/bin/sendmail";

It probably makes sense to use `pkgs.system-sendmail` instead
