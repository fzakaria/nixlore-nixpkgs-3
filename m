From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Sat, 26 Dec 2026 10:10:41 +0000
Message-ID: <570118.rc5059989052@nixpkgs.nixlore.dev>
In-Reply-To: <570118.rc5056284964@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev> <570118.rc5056284964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#discussion_r5059989052
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/strata/package.nix b/pkgs/by-name/st/strata/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    install -Dm644 data/icons/scalable/apps/io.github.lgse.Strata.svg \
> +      "$out/share/icons/hicolor/scalable/apps/io.github.lgse.Strata.svg"
> +
> +    # FileManager1 is a shared bus name: retain an opt-in template only.
> +    install -Dm644 data/io.github.lgse.Strata.FileManager1.service \
> +      "$out/share/strata/io.github.lgse.Strata.FileManager1.service"
> +    substituteInPlace "$out/share/strata/io.github.lgse.Strata.FileManager1.service" \
> +      --replace-fail /usr/bin/strata "$out/bin/strata"

Thanks for the review. I originally included `$out/share/strata/io.github.lgse.Strata.FileManager1.service` just to stay aligned with upstream's `package.nix`, but it isn't actually used at runtime or scanned by D-Bus, so I removed it from `postInstall` along with its two `installCheckPhase` checks.

D-Bus `.service` files require an absolute path in `Exec=` (they cannot use a bare basename), and on Nix/NixOS this service is normally managed declaratively via `passthru.fileManagerService`, which places the file under `share/dbus-1/services/` and stays GC-rooted when referenced by the configuration. The check ensuring the main package does not install into `share/dbus-1/services/` unconditionally is kept.
