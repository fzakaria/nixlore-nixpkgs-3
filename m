From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: do not import configuration from the base image
Date: Wed, 26 Jul 2017 17:15:37 +0000
Message-ID: <27634.rc129637639@nixpkgs.nixlore.dev>
In-Reply-To: <27634.rc129529808@nixpkgs.nixlore.dev>
References: <27634@nixpkgs.nixlore.dev> <27634.rc129529808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27634#discussion_r129637639
X-GitHub-Login: nlewo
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

@lo1tuma Ok, the latest patch did this.

FYI, regarding the manifest.json and image config, I started to work a bit on them https://github.com/nlewo/nixpkgs-contrail/blob/master/jobset.nix#L40 since they are required to push the image to a v2 registry.
I will try to upstream these changes later.
