From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:46:24 +0000
Message-ID: <550761.rc3743833602@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.f52fe76c616a@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.f52fe76c616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743833602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809124624.0AT54Sjqwadrr6jv8jzylTMmZzWDNKtfKLjZxEBCBWw@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qttranslations.nix b/pkgs/development/libraries/qt-6/modules/qttranslations.nix
> @@ -1,12 +1,24 @@
> [...]
>  }:
>  
>  qtModule {
>    pname = "qttranslations";
> -  nativeBuildInputs = [ qttools ];
> +  nativeBuildInputs = [
> +    qttools
> +    python3

Could you explain why is this needed all of a sudden.
