From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vollkorn: init at 4.105
Date: Sat, 28 Mar 2020 13:09:25 +0000
Message-ID: <83028.rc399660705@nixpkgs.nixlore.dev>
In-Reply-To: <83028.patch.c0560d180f8c@nixpkgs.nixlore.dev>
References: <83028@nixpkgs.nixlore.dev> <83028.patch.c0560d180f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83028#discussion_r399660705
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/vollkorn/default.nix b/pkgs/data/fonts/vollkorn/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    unzip -j $downloadedFile \*.woff2 -d $out/share/fonts/woff2
> +    unzip -j $downloadedFile \*.eot   -d $out/share/fonts/EOT
> +    unzip -j $downloadedFile \*.txt   -d "$out/share/doc/${name}"
> +  '';
> +
> +  sha256 = "0pvy72v8wsnghww67vy8i1wyk4nikyh8pylk7gjp21ar754sih3k";
> +
> +  meta = with lib; {

A package needs a `maintainer` :)

Please add yourself (as you created the package), and also add yourself to maintainers/maintainer-list.nix in a separate commit.
