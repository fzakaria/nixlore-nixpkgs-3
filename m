From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Tue, 24 Dec 2019 17:06:16 +0000
Message-ID: <76420.rc361202003@nixpkgs.nixlore.dev>
In-Reply-To: <76420.patch.d037e64ef6c8@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev> <76420.patch.d037e64ef6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#discussion_r361202003
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -0,0 +1,103 @@
> [...]
> +      (cd $FLUTTER_TOOLS_DIR && $PUB upgrade --offline)
> +
> +      local revision="$(cd "$FLUTTER_ROOT"; git rev-parse HEAD)"
> +      "$DART" --snapshot="$SNAPSHOT_PATH" --packages="$FLUTTER_TOOLS_DIR/.packages" "$SCRIPT_PATH"
> +      echo "$revision" > "$STAMP_PATH"
> +
> +      mkdir -p $PWD/.cache
> +      ./bin/flutter --version # required to avoid launch error

must be replaced by precache or similar command.
