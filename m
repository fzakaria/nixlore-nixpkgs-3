From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostinato: fix build
Date: Thu, 09 Mar 2017 14:35:09 +0000
Message-ID: <23667.rc105176580@nixpkgs.nixlore.dev>
In-Reply-To: <23667.patch.ce3e05932f23@nixpkgs.nixlore.dev>
References: <23667@nixpkgs.nixlore.dev> <23667.patch.ce3e05932f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23667#discussion_r105176580
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
> @@ -22,42 +24,41 @@ stdenv.mkDerivation rec {
> [...]
>      description = "A packet traffic generator and analyzer";
> -    homepage = http://ostinato.org;
> -    license = licenses.gpl3;
> +    homepage    = http://ostinato.org;
> +    license     = licenses.gpl3;
>      maintainers = with maintainers; [ rick68 ];
> -    platforms = platforms.linux;  # also OS X and cygwin
> +    platforms   = with platforms; linux + darwin + cygwin;

This needs to use `++` not `+`.
