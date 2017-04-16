From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: reinit at 1.0.8
Date: Sun, 16 Apr 2017 19:48:45 +0000
Message-ID: <23985.rc111690760@nixpkgs.nixlore.dev>
In-Reply-To: <23985.rc106652803@nixpkgs.nixlore.dev>
References: <23985@nixpkgs.nixlore.dev> <23985.rc106652803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23985#discussion_r111690760
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/snark/default.nix b/pkgs/applications/altcoins/zcash/snark/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "CURVE=ALT_BN128"
> +    "NO_SUPERCOP=1"
> +    "STATIC=1"
> +  ];
> +
> +  buildPhase = ''
> +    CXXFLAGS="-fPIC -DBINARY_OUTPUT -DNO_PT_COMPRESSION=1" \
> +    make lib \

Probably just PREFIX=$(out) is needed.
