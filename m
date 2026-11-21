From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:27:57 +0000
Message-ID: <587941.rc4652235009@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652235009
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112757.l3VHUUCD2WNTB154oKQD5g5RHAYwl1nDFh_RlxpFdg4@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    export QT_PLUGIN_PATH="${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}:${qt6.qtmultimedia}/${qt6.qtbase.qtPluginPrefix}"
> +    export QML2_IMPORT_PATH="${qt6.qtdeclarative}/${qt6.qtbase.qtQmlPrefix}:${qt6.qtmultimedia}/${qt6.qtbase.qtQmlPrefix}"
> +    ctest --output-on-failure --timeout 120 \
> +      -R '^qt_(offline|playback_queue_regression)$'
> +    node ../scripts/check-packaged-core.cjs ../output/native-resources/MusicBridge
> +    node ../Qt/tests/local-lyrics.cjs ../output/native-resources/MusicBridge
> +    runHook postCheck
> +  '';

We can reuse `ctestCheckHook` (with `dontUseNinjaCheck = true;` and `ctestFlags`) and `writableTmpDirAsHomeHook`, and use `lib.makeSearchPath` for the qt env vars. Also in `1.3.25`, `qt_storage_regression` and `qt_transition_analysis_regression` can be included in the offline CTest filter (matching `scripts/test.cjs`). See [`ctestCheckHook`](https://nixos.org/manual/nixpkgs/stable/#cmake-ctest) and [`writableTmpDirAsHomeHook`](https://nixos.org/manual/nixpkgs/stable/#writableTmpDirAsHomeHook).

```suggestion
  doCheck = true;
  dontUseNinjaCheck = true;

  nativeCheckInputs = [
    ctestCheckHook
    fontconfig
    writableTmpDirAsHomeHook
  ];

  ctestFlags = [
    "--timeout"
    "120"
    "-R"
    "^qt_(offline|storage_regression|playback_queue_regression|transition_analysis_regression)$"
  ];

  preCheck = ''
    export XDG_RUNTIME_DIR="$(mktemp -d)"
    export QT_QPA_PLATFORM=offscreen
    export FONTCONFIG_FILE="${fontconfig.out}/etc/fonts/fonts.conf"
    export QT_PLUGIN_PATH="${lib.makeSearchPath qt6.qtbase.qtPluginPrefix [ qt6.qtbase qt6.qtmultimedia ]}"
    export QML2_IMPORT_PATH="${lib.makeSearchPath qt6.qtbase.qtQmlPrefix [ qt6.qtdeclarative qt6.qtmultimedia ]}"
  '';

  postCheck = ''
    node ../scripts/check-packaged-core.cjs ../output/native-resources/MusicBridge
    node ../Qt/tests/local-lyrics.cjs ../output/native-resources/MusicBridge
  '';
```
