From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 12:46:24 +0000
Message-ID: <550761.rc3743833602@nixpkgs.nixlore.dev>
In-Reply-To: <550761.patch.56bb216d6c39@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.patch.56bb216d6c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743833602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809124624.ZHQT9aiPnPX_tTeIeOTDA2Ep3ntK_vLgY6tT_D0IO_A@z>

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
