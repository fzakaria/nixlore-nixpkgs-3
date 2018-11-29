From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 15:54:10 +0000
Message-ID: <51195.rc237544798@nixpkgs.nixlore.dev>
In-Reply-To: <51195.rc237498745@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev> <51195.rc237498745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#discussion_r237544798
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16120,6 +16120,8 @@ with pkgs;
>  
>    chromiumDev = lowPrio (chromium.override { channel = "dev"; });
>  
> +  chromiumUngoogled = lowPrio (chromium.override { ungoogled = true; });

What if I add `chromiumUnstable` back to all-packages.nix, let Borg build it once (or if Borg could build with an override), then remove it. Since the patches are fetched instead of vendored/hardcoded, to keep them up-to-date I just have to update the git rev and sha256.
