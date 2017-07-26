From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: do not import configuration from the base image
Date: Wed, 26 Jul 2017 17:50:00 +0000
Message-ID: <27634.rc129647042@nixpkgs.nixlore.dev>
In-Reply-To: <27634.rc129529808@nixpkgs.nixlore.dev>
References: <27634@nixpkgs.nixlore.dev> <27634.rc129529808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27634#discussion_r129647042
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -434,6 +434,8 @@ rec {
>          if [[ -n "$fromImage" ]]; then
>            echo "Unpacking base image..."
>            tar -C image -xpf "$fromImage"
> +          # Do not import the base image configuration
> +          rm -f image/*.json

I also made a patch to make `buildImage` produce image spec v1.2 compatible images, see https://github.com/holidaycheck/nixpkgs/commit/ece423325be64bbf0d0d9424d0441e485617faad

Before submitting this patch to upstream I still want to implement a test for `dockerTools`.
