From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sun, 09 Aug 2026 15:43:47 +0000
Message-ID: <550761.rc3744327110@nixpkgs.nixlore.dev>
In-Reply-To: <550761.rc3743819660@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev> <550761.rc3743819660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#discussion_r3744327110
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809154347.uU9urpS98dkjCA1bJSmACDqx7hRYPz9RQ1L8c9d6lGw@z>

> diff --git a/pkgs/development/libraries/qt-6/modules/qtsensors.nix b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
> @@ -12,4 +13,14 @@ qtModule {
>      qtdeclarative
>      qtsvg
>    ];
> +
> +  buildInputs = [
> +    # sensorfw # not available in nixpkgs

I made a quick attempt at packaging it, but it didn't trivially work (issues with output paths that probably need to be patched in some way) and since this is an optional dependency that I have no interest in maintaining I'm just going to drop this when I update this PR.
