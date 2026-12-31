From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 13:54:45 +0000
Message-ID: <607250.rc5109700506@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109700506
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231135445.EsIDM4pCZy9HFz5Tbx9SeXinafyVJkgj723cMpL9G-c@z>

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +    magick "$TMPDIR/mdm-icon.png" -resize 256x256 \
> +      $out/share/icons/hicolor/256x256/apps/misterdownloadmanager.png
> +
> +    install -Dm644 crates/app/assets/icons/app/mdm-symbolic.svg \
> +      $out/share/icons/hicolor/scalable/apps/misterdownloadmanager-symbolic.svg
> +
> +    wrapProgram $out/bin/misterdownloadmanager \
> +      --set MDM_PROGRAM $out/bin/misterdownloadmanager \

Regarding this and the autostart patch on lines 129–137, wouldn't persisting `$out/bin/misterdownloadmanager` cause autostart to ref an outdated store path after an upgrade or fail after a garbage collection?
Could we use a stable executable reference instead?
