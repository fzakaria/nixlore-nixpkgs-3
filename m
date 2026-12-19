From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanone-kaffeesatz: build from source, use installFonts
Date: Sat, 19 Dec 2026 22:37:34 +0000
Message-ID: <531833.rc4990282963@nixpkgs.nixlore.dev>
In-Reply-To: <531833.rc4849747352@nixpkgs.nixlore.dev>
References: <531833@nixpkgs.nixlore.dev> <531833.rc4849747352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531833#discussion_r4990282963
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219223734.kYE2kUu38HPQ5XmXKEy5jU562f7-y7xmMIBbqEUPRWw@z>

> diff --git a/pkgs/by-name/ya/yanone-kaffeesatz/package.nix b/pkgs/by-name/ya/yanone-kaffeesatz/package.nix
> @@ -1,32 +1,73 @@
> [...]
> +    installFonts
> +    python3Packages.fontmake
> +    python3Packages.fontbakery
> +    python3Packages.gftools
> +  ];
>  
> +  dontUseNinjaBuild = true;
> +  dontUseNinjaInstall = true;

I just did that to follow their `requirements.txt`, I can change it if you prefer
