From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Tue, 08 May 2018 19:55:07 +0000
Message-ID: <25892.rc186847843@nixpkgs.nixlore.dev>
In-Reply-To: <25892.rc186846198@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev> <25892.rc186846198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#discussion_r186847843
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -257,4 +257,9 @@ with lib;
>           The prometheus exporters are now configured using `services.prometheus.exporters'.
>           See the 18.03 release notes for more information.
>         '' ));
> +
> +    # Fontconfig
> +    (mkRemovedOptionModule [ "fonts" "fontconfig" "dpi" ] "Use display server-specific options")
> +  ];

Good catch, bad rebase. Fixed!
