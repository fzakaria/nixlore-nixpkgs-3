From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moletun: init at 2.3.1
Date: Wed, 16 Dec 2026 15:37:29 +0000
Message-ID: <603180.rc4948576965@nixpkgs.nixlore.dev>
In-Reply-To: <603180.patch.e73a5c38592f@nixpkgs.nixlore.dev>
References: <603180@nixpkgs.nixlore.dev> <603180.patch.e73a5c38592f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603180#discussion_r4948576965
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moletun/package.nix b/pkgs/by-name/mo/moletun/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    Comment=Play LAN games with friends over the internet
> +    Exec=$out/bin/moletun %u
> +    Icon=mole
> +    Terminal=false
> +    Type=Application
> +    Categories=Game;Network;
> +    MimeType=x-scheme-handler/mole;
> +    EOF

Please use `makeDesktopItem` and `copyDesktopItems` instead
