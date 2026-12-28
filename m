From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-delta: init at 0.33.0
Date: Mon, 28 Dec 2026 17:49:46 +0000
Message-ID: <608373.rc5077007911@nixpkgs.nixlore.dev>
In-Reply-To: <608373.rc5076603790@nixpkgs.nixlore.dev>
References: <608373@nixpkgs.nixlore.dev> <608373.rc5076603790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608373#discussion_r5077007911
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-delta/package.nix b/pkgs/by-name/ze/zed-delta/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +    for desktopFile in "$appDir"/share/applications/*.desktop; do
> +      output="$out/share/applications/$(basename "$desktopFile")"
> +      if grep -q '^Exec=delta-app ' "$desktopFile"; then
> +        substitute "$desktopFile" "$output" \
> +          --replace-fail "Exec=delta-app " "Exec=$out/bin/delta open "
> +      else
> +        substitute "$desktopFile" "$output" \
> +          --replace-fail "Exec=delta " "Exec=$out/bin/delta "

Fixed in 91207e133451: desktop entries now keep the relative `Exec=delta open %U` (legacy `delta-app` entries are rewritten to `Exec=delta open ...`), and the install check verifies the relative `Exec` line.
