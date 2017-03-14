From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcachegrind: init at 16.12.3
Date: Tue, 14 Mar 2017 08:32:22 +0000
Message-ID: <23812.rc105849718@nixpkgs.nixlore.dev>
In-Reply-To: <23812.rc105813822@nixpkgs.nixlore.dev>
References: <23812@nixpkgs.nixlore.dev> <23812.rc105813822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23812#discussion_r105849718
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/qcachegrind/default.nix b/pkgs/development/tools/analysis/qcachegrind/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, fetchurl, bash, cmake, qt57, graphviz,  qmakeHook, makeQtWrapper, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kcachegrind-${version}";
> +  version = "16.12.2";
> +
> +  src = fetchurl {
> +    url = "http://download.kde.org/stable/applications/${version}/src/${name}.tar.xz";

e.g.:
```
  '' + stdenv.lib.optionalString (stdenv.isLinux) ''
     mkdir -p "$out/share/applications"
     cat > "$out/share/applications/cgview.desktop" << __EOF__
     [Desktop Entry]
     Exec=$out/bin/cgview
     Name=Cachgrind View
     GenericName=Profiling Visualization
     Terminal=true
     Type=Application
     Categories=Qt;Development;Profiling;
     __EOF__
     wrapQtProgram $out/bin/cgview

     cat > "$out/share/applications/qcachegrind.desktop" << __EOF__
     [Desktop Entry]
     Exec=$out/bin/qcachegrind
     Name=QCachgrind
     GenericName=Profiling Visualization
     Terminal=false
     Type=Application
     Categories=Qt;Development;Profiling;
     __EOF__
     wrapQtProgram $out/bin/qcachegrind
  ''
```
