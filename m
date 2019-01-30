From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook.sh: only wrap links when required
Date: Wed, 30 Jan 2019 09:15:05 +0000
Message-ID: <54909.rc252170028@nixpkgs.nixlore.dev>
In-Reply-To: <54909.patch.bbb2f93cee60@nixpkgs.nixlore.dev>
References: <54909@nixpkgs.nixlore.dev> <54909.patch.bbb2f93cee60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54909#discussion_r252170028
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -36,16 +36,38 @@ wrapGAppsHook() {
> [...]
> +
> +    # wrap links to binaries that point outside targetDirs
> +    # Note: links to binaries within targetDirs do not need
> +    #       to be wrapped as the binaries have already been wrapped
> +    find "${targetDirsThatExist[@]}" -type l -xtype f -executable -print0 \
> +      | while IFS= read -r -d '' linkPath; do
> +        linkPathReal=$(realpath "${linkPath}")
> +        for targetPath in "${targetDirsRealPath[@]}"; do

Making targetDirsRealPath an associative array would be preferable here to avoid
quadratic complexity.

```bash
if [[ -n ${targetDirsRealPath[$linkpath]} ]]; then
   echo "Not wrapping link: '$linkPath' (already wrapped)"
   continue
fi
```
