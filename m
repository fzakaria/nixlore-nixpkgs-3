From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktouch: init at 18.12.0
Date: Sun, 13 Jan 2019 11:46:48 +0000
Message-ID: <53859.rc247343299@nixpkgs.nixlore.dev>
In-Reply-To: <53859.rc247334480@nixpkgs.nixlore.dev>
References: <53859@nixpkgs.nixlore.dev> <53859.rc247334480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53859#discussion_r247343299
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.11/qtdeclarative.patch b/pkgs/development/libraries/qt-5/5.11/qtdeclarative.patch
> @@ -18,6 +18,19 @@ index 005db4248..685c5b1b2 100644
> [...]
> +--- a/tools/qmlcachegen/Qt5QuickCompilerConfig.cmake
> ++++ b/tools/qmlcachegen/Qt5QuickCompilerConfig.cmake
> +@@ -17,7 +17,7 @@ function(QTQUICK_COMPILER_ADD_RESOURCES outfiles)
> + 
> +     find_package(Qt5 COMPONENTS Qml Core)
> + 
> +-    set(compiler_path "${_qt5Core_install_prefix}/bin/qmlcachegen")
> ++    set(compiler_path "qmlcachegen")

Although I'm afraid this might get rejected: Qt stores a lot of its development tools under /var/lib{,exec} , which in most FHS distros is not in PATH. So our approach of relying the binary to be in our PATH won't work there.
