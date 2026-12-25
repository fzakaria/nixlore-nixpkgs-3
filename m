From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strata: init at 1.5.0
Date: Fri, 25 Dec 2026 17:26:30 +0000
Message-ID: <570118.rc5056284495@nixpkgs.nixlore.dev>
In-Reply-To: <570118.patch.c0e64d9c4c04@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev> <570118.patch.c0e64d9c4c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#discussion_r5056284495
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225172630.RSlab6oaRiBpP7cWbqHFDMwSSrulXVzDHAqTuvIEtlY@z>

> diff --git a/pkgs/by-name/st/strata/package.nix b/pkgs/by-name/st/strata/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    )
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 data/io.github.lgse.Strata.desktop \
> +      "$out/share/applications/io.github.lgse.Strata.desktop"
> +    substituteInPlace "$out/share/applications/io.github.lgse.Strata.desktop" \
> +      --replace-fail 'Exec=strata %U' "Exec=$out/bin/strata %U"

Please don't put absolute store paths in `Exec` and `Icon` in [xdg desktop entries](https://specifications.freedesktop.org/desktop-entry-spec/latest/). Desktop environments like GNOME tend to _copy_ such files to `~/.config/autostart` when they are marked for automatic startup. Since these copies don't get their own gcroot their store path references will go inevitably go stale. Please use the basename of executables (assuming its available in `$out/bin/` and `$PATH`) and icons (`$out/share/{pixmap,icons}`) instead.
