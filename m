From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: init at 81.0.4044.92-2
Date: Sun, 16 Feb 2020 06:34:22 +0000
Message-ID: <76082.rc379878995@nixpkgs.nixlore.dev>
In-Reply-To: <76082.patch.7205bd64a38d@nixpkgs.nixlore.dev>
References: <76082@nixpkgs.nixlore.dev> <76082.patch.7205bd64a38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76082#discussion_r379878995
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/update.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/update.nix
> @@ -0,0 +1,271 @@
> [...]
> +      Using this method, we can distinguish whether the URL is available or
> +      whether it's not based on the actual content.
> +
> +      So let's use tryEval as soon as it's working with fetchurl in Nix.
> +    */
> +    tryFetch = url: let
> +      # SHA1 hash collisions from https://shattered.io/static/shattered.pdf:
> +      collisions = runCommand "sha1-collisions" {

It's still here: https://github.com/NixOS/nixpkgs/blob/08f68313a47a2093dc0f408a706b2c125bc59c95/pkgs/applications/networking/browsers/chromium/update.nix#L113

(this PR is just a copy of the chromium directory with whatever small changes are required to apply the ungoogled-chromium patchset)
