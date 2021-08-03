From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Tue, 03 Aug 2021 23:32:42 +0000
Message-ID: <26805.rc682168047@nixpkgs.nixlore.dev>
In-Reply-To: <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.patch.469fd8983276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r682168047
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -324,21 +396,106 @@ findInputs() {
> [...]
> +        # Host offset relative to the package currently being
> +        # built---as absolute an offset as will be used.
> +        local -i hostOffsetNext
> +        hostOffsetNext="$(mapOffset relHostOffset)"
> +
> +        # Ensure we're in bounds relative to the package currently
> +        # being built.
> +        [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]] || continue

This naïve substring match considers `1` to be a substring of `-1`. Did you mean to write this?

```diff
-         [[ "${allPlatOffsets[*]}" = *"$hostOffsetNext"*  ]] || continue
+         [[ " ${allPlatOffsets[*]} " = *" $hostOffsetNext "* ]] || continue
```
