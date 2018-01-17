From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 08:00:54 +0000
Message-ID: <33886.rc161977572@nixpkgs.nixlore.dev>
In-Reply-To: <33886.rc161968915@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.rc161968915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161977572
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-DBUILD_AVX512=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://01.org/hyperscan;
> +    description = "A high-performance multiple regex matching library";
> +    license = [ licenses.bsd3 licenses.bsd2 licenses.boost ];

`with licenses; [ ... boost ]` does not evaluate, FYI, because `boost` is also included in the function arguments.
