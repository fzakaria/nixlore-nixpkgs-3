From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrap-gapps-hook.sh: only wrap links when required
Date: Wed, 30 Jan 2019 13:56:39 +0000
Message-ID: <54909.rc252265254@nixpkgs.nixlore.dev>
In-Reply-To: <54909.rc252170028@nixpkgs.nixlore.dev>
References: <54909@nixpkgs.nixlore.dev> <54909.rc252170028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54909#discussion_r252265254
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

@Mic92 Thanks for the review and for the nix-review program which proved very helpful in testing.

I'm not sure if an associative array will help here as the comparison at line 63 is intended to match any linkPathReal that starts with the prefix targetPath:

`if [[ "$linkPathReal" == "$targetPath"* ]]; then`

In the context of this script, targetDirsRealPath should have at most two elements, so performance should remain linear with respect to iterating over the symbolic links.

That said, your comment prompted me to review the code again and I think that there is a bug if neither /bin or /libexec exists in a package. I'll need to fix that!
