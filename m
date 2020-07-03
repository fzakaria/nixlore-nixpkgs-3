From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirage: init at 0.5.1
Date: Fri, 03 Jul 2020 23:50:41 +0000
Message-ID: <84150.rc449720767@nixpkgs.nixlore.dev>
In-Reply-To: <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
References: <84150@nixpkgs.nixlore.dev> <84150.patch.fa027d9287b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84150#discussion_r449720767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  qmakeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  dontWrapQtApps = true;
> +  postInstall = ''
> +    buildPythonPath "$out $pythonPath"
> +    wrapProgram $out/bin/mirage \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --prefix QML2_IMPORT_PATH : "${pyotherside}/${qtbase.qtQmlPrefix}" \

```suggestion
```
`qtWrapperArgs` already contains this:
```
export QML2_IMPORT_PATH='/nix/store/3z4vm3gsf9zvsj9im9xmx8pmdia8cjqq-pyotherside-1.5.9/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/bwb21a1m1hxfm86pi80jpzyn5ifwsgy3-qtbase-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/ld7i0cabvwr0h29hz3ki3gh58flqqxq5-qtsvg-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QT_PLUGIN_PATH='/nix/store/khzs0230q9q1frzn2sbr12rm2rkj2dy4-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/khzs0230q9q1frzn2sbr12rm2rkj2dy4-qtdeclarative-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/7gryqwfpwgs2a9y7p69aspb94pp2vldq-qtquickcontrols-5.12.7/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/vqii2i8zzgmp0qfsabw9ddi9a12vqhag-qtwayland-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/vqii2i8zzgmp0qfsabw9ddi9a12vqhag-qtwayland-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QT_PLUGIN_PATH='/nix/store/bhp1nf5hdziqqaz1nx29h5xjqfyhfkc7-qtmultimedia-5.12.7-bin/lib/qt-5.12.7/plugins'${QT_PLUGIN_PATH:+':'}$QT_PLUGIN_PATH
export QML2_IMPORT_PATH='/nix/store/bhp1nf5hdziqqaz1nx29h5xjqfyhfkc7-qtmultimedia-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/bgh3cr3r8jnslv2md61wiy0wdkq8ma2h-qtquickcontrols2-5.12.7-bin/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/yrh0y72079xfrhq9lcndn2wxabnrbd1q-qtgraphicaleffects-5.12.7/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
export QML2_IMPORT_PATH='/nix/store/3z4vm3gsf9zvsj9im9xmx8pmdia8cjqq-pyotherside-1.5.9/lib/qt-5.12.7/qml'${QML2_IMPORT_PATH:+':'}$QML2_IMPORT_PATH
```
