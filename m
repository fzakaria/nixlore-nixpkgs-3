From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 13:30:59 +0000
Message-ID: <550761.rc3743951358@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743794409@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743794409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3743951358
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809133059.xOuDxHwf7etG3S9Yv9EDnKqMyCl7lDT93cwwym2iiEU@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
> @@ -15,5 +18,13 @@ qtModule rec {
>      hash = "sha256-GWaF4iCPtATL1mJkPHVY0rom8R2FMNWGahE3KWBlfV8=";
>    };
>  
> -  propagatedBuildInputs = [ qtbase ];
> +  propagatedBuildInputs = [
> +    qtbase
> +    qtdeclarative
> +    qtwebsockets

Should've been split off into an "add optional dependencies" commit.
