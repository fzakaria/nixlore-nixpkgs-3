From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: don't use grep -q, as it causes Broken pipe
Date: Thu, 07 Mar 2019 18:00:56 +0000
Message-ID: <56958.rc263500393@nixpkgs.nixlore.dev>
In-Reply-To: <56958.rc263491941@nixpkgs.nixlore.dev>
References: <56958@nixpkgs.nixlore.dev> <56958.rc263491941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56958#discussion_r263500393
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -207,10 +209,11 @@ autoPatchelf() {
> [...]
>        segmentHeaders="$(LANG=C readelf -l "$file")"
>        # Skip if the ELF file doesn't have segment headers (eg. object files).
> -      echo "$segmentHeaders" | grep -q '^Program Headers:' || continue
> +      # not using grep -q, because it can cause Broken pipe
> +      [ -n "$(echo "$segmentHeaders" | grep '^Program Headers:')" ] || continue
>        if isExecutable "$file"; then
>            # Skip if the executable is statically linked.
> -          echo "$segmentHeaders" | grep -q "^ *INTERP\\>" || continue

@aszlig this is exactly the place where it failed, notice lines:
```
/nix/store/../setup-hook: line 213: echo: write error: Broken pipe
/nix/store/../setup-hook: line 210: echo: write error: Broken pipe
```
