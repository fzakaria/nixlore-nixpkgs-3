From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Do not use appendToName in all-packages.nix
Date: Thu, 21 Jan 2021 21:47:50 +0000
Message-ID: <68519.c764962744@nixpkgs.nixlore.dev>
In-Reply-To: <68519@nixpkgs.nixlore.dev>
References: <68519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68519#issuecomment-764962744
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can still be seen in some places:

```
[davidak@gaming:~/code/nixpkgs]$ grep -R appendToName .
./pkgs/build-support/emacs/wrapper.nix:  (appendToName "with-packages" emacs).name
./pkgs/development/libraries/nuspell/wrapper.nix:  name = (appendToName "with-dicts" nuspell).name;
./pkgs/development/libraries/hunspell/wrapper.nix:  name = (appendToName "with-dicts" hunspell).name;
./pkgs/development/idris-modules/with-packages.nix:lib.appendToName "with-packages" (symlinkJoin {
./pkgs/misc/lilypond/with-fonts.nix:lib.appendToName "with-fonts" (symlinkJoin {
./pkgs/applications/networking/cluster/terraform/default.nix:          lib.appendToName "with-plugins" (stdenv.mkDerivation {
./pkgs/applications/editors/eclipse/default.nix:      name = (lib.meta.appendToName "with-plugins" eclipse).name;
./pkgs/applications/radio/gnuradio/wrapper.nix:  name = (lib.appendToName "wrapped" unwrapped).name;
./pkgs/top-level/all-packages.nix:  inherit (lib) lowPrio hiPrio appendToName makeOverridable;
./pkgs/top-level/all-packages.nix:  amuleDaemon = appendToName "daemon" (amule.override {
./pkgs/top-level/all-packages.nix:  amuleGui = appendToName "gui" (amule.override {
./pkgs/top-level/all-packages.nix:  asciidoc-full = appendToName "full" (asciidoc.override {
./pkgs/top-level/all-packages.nix:  asciidoc-full-with-plugins = appendToName "full-with-plugins" (asciidoc.override {
./pkgs/top-level/all-packages.nix:  gawkInteractive = appendToName "interactive"
./pkgs/top-level/all-packages.nix:  hdf5-mpi = appendToName "mpi" (hdf5.override {
./pkgs/top-level/all-packages.nix:  hdf5-cpp = appendToName "cpp" (hdf5.override {
./pkgs/top-level/all-packages.nix:  hdf5-fortran = appendToName "fortran" (hdf5.override {
./pkgs/top-level/all-packages.nix:  hdf5-threadsafe = appendToName "threadsafe" (hdf5.overrideAttrs (oldAttrs: {
./pkgs/top-level/all-packages.nix:  netcdf-mpi = appendToName "mpi" (netcdf.override {
./pkgs/top-level/all-packages.nix:  openssh_hpn = pkgs.appendToName "with-hpn" (openssh.override {
./pkgs/top-level/all-packages.nix:  openssh_gssapi = pkgs.appendToName "with-gssapi" (openssh.override {
./pkgs/top-level/all-packages.nix:    (if pluginSupport then appendToName "with-plugin" else x: x)
./pkgs/top-level/all-packages.nix:  texinfoInteractive = appendToName "interactive" (
./pkgs/top-level/all-packages.nix:  gmpxx = appendToName "with-cxx" (gmp.override { cxx = true; });
./pkgs/top-level/all-packages.nix:  highfive-mpi = appendToName "mpi" (highfive.override {
./pkgs/top-level/all-packages.nix:  qt48Full = appendToName "full" (qt48.override {
./pkgs/top-level/all-packages.nix:  sqlite-interactive = appendToName "interactive" (sqlite.override { interactive = true; }).bin;
./pkgs/top-level/all-packages.nix:  util-linuxMinimal = if stdenv.isLinux then appendToName "minimal" (util-linux.override {
./pkgs/top-level/all-packages.nix:  emacs27-nox = lowPrio (appendToName "nox" (emacs27.override {
./pkgs/top-level/all-packages.nix:  emacs26-nox = lowPrio (appendToName "nox" (emacs26.override {
./pkgs/top-level/all-packages.nix:  gitSVN = lowPrio (appendToName "with-svn" (git.override {
./pkgs/top-level/all-packages.nix:  gitMinimal = appendToName "minimal" (git.override {
./pkgs/top-level/all-packages.nix:  mercurialFull = appendToName "full" (pkgs.mercurial.override { guiSupport = true; });
./pkgs/top-level/all-packages.nix:  subversionClient = appendToName "client" (pkgs.subversion.override {
./pkgs/top-level/all-packages.nix:  neuron-mpi = appendToName "mpi" (neuron.override {
./pkgs/top-level/all-packages.nix:  raxml-mpi = appendToName "mpi" (raxml.override {
./pkgs/top-level/all-packages.nix:  dblatexFull = appendToName "full" (dblatex.override {
./pkgs/top-level/all-packages.nix:  ghostscriptX = appendToName "with-X" (ghostscript.override {
./pkgs/top-level/python-packages.nix:  binwalk-full = appendToName "full" (self.binwalk.override {
```
