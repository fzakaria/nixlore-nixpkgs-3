From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix paths returned by qmake -query
Date: Mon, 29 Apr 2019 09:18:47 +0000
Message-ID: <57097.rc279288758@nixpkgs.nixlore.dev>
In-Reply-To: <57097.rc279163753@nixpkgs.nixlore.dev>
References: <57097@nixpkgs.nixlore.dev> <57097.rc279163753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57097#discussion_r279288758
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -376,6 +376,18 @@ stdenv.mkDerivation {
>        moveToOutput bin "$dev"
>      ''
> 
> +    # Fix paths returned by qmake -query
> +    + ''
> +      cat > $dev/bin/qt.conf <<EOF

I am not sure I know all the effects of a derivation being installed in a user environment as I am by far not a Nix expert, but as long as that only entails the ```bin``` subfolder being added to the ```PATH```, the added file should have no side effects, at least according official [documentation on qt.conf](https://doc.qt.io/qt-5/qt-conf.html):

    QLibraryInfo will load qt.conf from one of the following locations:

    - :/qt/etc/qt.conf using the resource system
    - on macOS, in the Resource directory inside the application bundle, for example assistant.app/Contents/Resources/qt.conf
    - in the directory containing the application executable, i.e. QCoreApplication::applicationDirPath() + QDir::separator() + "qt.conf"

The ```qt.conf``` file should only really affect the binaries inside the derivations ```bin``` folder
