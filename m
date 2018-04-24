From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde_applications: 17.12.3 -> 18.04.0
Date: Tue, 24 Apr 2018 11:34:14 +0000
Message-ID: <39257.rc183696019@nixpkgs.nixlore.dev>
In-Reply-To: <39257.patch.b933157f44b5@nixpkgs.nixlore.dev>
References: <39257@nixpkgs.nixlore.dev> <39257.patch.b933157f44b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39257#discussion_r183696019
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kholidays.nix b/pkgs/development/libraries/kde-frameworks/kholidays.nix
> @@ -8,7 +8,7 @@ mkDerivation {
>    name = "kholidays";
>    meta = {
>      license = with lib.licenses; [ gpl2 lgpl21 fdl12 ];
> -    maintainers = kdepimTeam;
> +    maintainers = lib.maintainers.bkchr;

The failing meta check is because maintainers is not a list.
I've fixed it and squashed it with your original kholidays commit.
