From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook.sh: only wrap links when required
Date: Fri, 01 Feb 2019 01:30:20 +0000
Message-ID: <54909.rc252907209@nixpkgs.nixlore.dev>
In-Reply-To: <54909.rc252871383@nixpkgs.nixlore.dev>
References: <54909@nixpkgs.nixlore.dev> <54909.rc252871383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54909#discussion_r252907209
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -36,16 +36,40 @@ wrapGAppsHook() {
> [...]
> +          linkPathReal=$(realpath "${linkPath}")
> +          for targetPath in "${targetDirsRealPath[@]}"; do
> +            if [[ "$linkPathReal" == "$targetPath"* ]]; then
> +              echo "Not wrapping link: '$linkPath' (already wrapped)"
> +              continue 2
> +            fi
> +          done
> +        echo "Wrapping link: '$linkPath'"

@jtojnar Thanks for the review. I made the indentation fix.
