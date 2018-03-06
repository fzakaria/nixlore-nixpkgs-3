From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-qt: init at 0.1.20170824
Date: Tue, 06 Mar 2018 19:02:32 +0000
Message-ID: <36320.rc172624709@nixpkgs.nixlore.dev>
In-Reply-To: <36320.rc172513607@nixpkgs.nixlore.dev>
References: <36320@nixpkgs.nixlore.dev> <36320.rc172513607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36320#discussion_r172624709
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsettings-qt/default.nix b/pkgs/development/libraries/gsettings-qt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # Parallel build not supported. It causes error when linking.
> +  enableParallelBuilding = false;
> +  
> +  doCheck = false;
> +
> +  patchPhase = ''
> +    substituteInPlace GSettings/gsettings-qt.pro --replace '$$[QT_INSTALL_QML]' "$out/$qtQmlPrefix"
> +    substituteInPlace GSettings/gsettings-qt.pro --replace '$$[QT_INSTALL_BINS]' "${qtdeclarative.dev}/bin"

In this case `$$[QT_INSTALL_BINS]` is being used to locate the binary `qmlplugindump`, which can be found as `${qtdeclarative.dev}/bin` or maybe in `$PATH`.

```
qmltypes.extra = export LD_PRELOAD=../src/libgsettings-qt.so.1; $$[QT_INSTALL_BINS]/qmlplugindump -notrelocatable GSettings 1.0 .. > $(INSTALL_ROOT)/$$installPath/plugins.qmltypes
```
