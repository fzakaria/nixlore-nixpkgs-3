From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 15:56:01 +0000
Message-ID: <51195.rc237545661@nixpkgs.nixlore.dev>
In-Reply-To: <51195.patch.bf45a50e099c@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev> <51195.patch.bf45a50e099c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#discussion_r237545661
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -162,7 +163,23 @@ let
>                  postFetch = "substituteInPlace $out --replace __aarch64__ SK_CPU_ARM64";
>                  sha256    = "018fbdzyw9rvia8m0qkk5gv8q8gl7x34rrjbn7mi1fgxdsayn22s";
>                }
> -            );
> +           ) ++ optional ungoogled
> +             (fetchgit {
> +               url    = "https://github.com/Eloston/ungoogled-chromium.git";
> +               rev    = "46bbd9f6686dd1ee2fa67ac94ddd618d0ae56d3b";

Is it possible to use release tags from here? https://github.com/Eloston/ungoogled-chromium/releases
