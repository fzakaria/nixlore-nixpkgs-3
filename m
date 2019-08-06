From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Tue, 06 Aug 2019 00:25:40 +0000
Message-ID: <65397.rc310840505@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc309779090@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc309779090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r310840505
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,524 @@
> [...]
> +      static_content_path = "${dataDir}/static_content";
> +      css_path            = "${dataDir}/static_content/css";
> +      pictures_path       = "${dataDir}/static_content/pictures";
> +      mhonarc             = "${pkgs.perlPackages.MHonArc}/bin/mhonarc";
> +    }));
> +
> +    environment = {
> +      systemPackages = [ pkg ];

There's `sympa.pl` which can be used for list administration. Also manual pages.
