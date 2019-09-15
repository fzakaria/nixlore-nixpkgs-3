From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome2: init at 2.4
Date: Sun, 15 Sep 2019 15:57:49 +0000
Message-ID: <65438.rc324469768@nixpkgs.nixlore.dev>
In-Reply-To: <65438.rc324464865@nixpkgs.nixlore.dev>
References: <65438@nixpkgs.nixlore.dev> <65438.rc324464865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65438#discussion_r324469768
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tome2/default.nix b/pkgs/games/tome2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit description;
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ cizra ];
> +    platforms = with platforms; [ "x86_64-linux" ];  # Most probably works fine on other platforms, but I don't have the hardware to test.

Let's try
