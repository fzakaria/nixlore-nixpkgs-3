From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook.sh: only wrap links when required
Date: Thu, 31 Jan 2019 22:44:22 +0000
Message-ID: <54909.rc252871383@nixpkgs.nixlore.dev>
In-Reply-To: <54909.patch.bbb2f93cee60@nixpkgs.nixlore.dev>
References: <54909@nixpkgs.nixlore.dev> <54909.patch.bbb2f93cee60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54909#discussion_r252871383
X-GitHub-Login: jtojnar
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

The indentation here is off.
