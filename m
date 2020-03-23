From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rofi-calc: init at 1.6
Date: Mon, 23 Mar 2020 16:21:11 +0000
Message-ID: <83136.rc396578816@nixpkgs.nixlore.dev>
In-Reply-To: <83136.patch.00e5f5e189c1@nixpkgs.nixlore.dev>
References: <83136@nixpkgs.nixlore.dev> <83136.patch.00e5f5e189c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83136#discussion_r396578816
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/rofi-calc/default.nix b/pkgs/applications/science/math/rofi-calc/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    sed "s|qalc_binary = \"qalc\"|qalc_binary = \"${libqalculate}/bin/qalc\"|" -i src/calc.c
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Do live calculations in rofi!";
> +    homepage = "https://github.com/svenstaro/rofi-calc";
> +    license = licenses.mit;
> +    mainteners = with maintainers; [ luc65r albakham ];

and the property is also called `maintainers`
