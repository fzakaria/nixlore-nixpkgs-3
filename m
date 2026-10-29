From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Thu, 29 Oct 2026 09:16:59 +0000
Message-ID: <576743.rc4410554810@nixpkgs.nixlore.dev>
In-Reply-To: <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.patch.ad34c27eb9c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4410554810
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029091659.aDM_FjQ3HI159NoL5fYcTja-N1ibB83sIheNEyWGCO8@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +            )
> +          )
> +          {
> +            gdscript = "sha256-hwI+Pohl3hPsNt2nXWMsvbAPvAqQBkJA4jPDmyi9sfA=";
> +            rpmspec = "sha256-BtQLFMo7ILRfwWN5/ow/GiTrZNOyGljlNosoRDCc8xM=";
> +          }
> +    )
> +  ],

Not a blocker but consider to do as in https://github.com/NixOS/nixpkgs/blob/31ecbaca1bdefa45dffc409f0250bd8039ea0010/pkgs/by-name/he/helix/package.nix#L11

i.e. making that argument `null` (which applies your "default overlay") and also expose the "default overlay" in `passthru`, this will make life easier for who overrides the grammars.
