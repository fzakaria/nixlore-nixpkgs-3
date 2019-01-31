From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook.sh: only wrap links when required
Date: Thu, 31 Jan 2019 13:13:18 +0000
Message-ID: <54909.rc252661189@nixpkgs.nixlore.dev>
In-Reply-To: <54909.rc252170028@nixpkgs.nixlore.dev>
References: <54909@nixpkgs.nixlore.dev> <54909.rc252170028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54909#discussion_r252661189
X-GitHub-Login: tollb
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

@Mic92 Thanks, again, for the review. I made the fix for when neither /bin or /libexec are present. I also switched to the staging branch as per @FRidh with the assistance of @grahamc.
