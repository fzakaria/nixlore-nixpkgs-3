From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setup hook of gobject-introspection in nativeBuildInputs does not run with strictDeps
Date: Sat, 09 Mar 2019 02:26:23 +0000
Message-ID: <56943.c471137692@nixpkgs.nixlore.dev>
In-Reply-To: <56943@nixpkgs.nixlore.dev>
References: <56943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-471137692
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is even more serious
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "setup-hook-test";
  unpackPhase = ":";
  dontBuild = true;
  nativeBuildInputs = [ wrapGAppsHook ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    touch $out/bin/test
    chmod +x $out/bin/test
    runHook postInstall
  '';
}
```
does not even pick up the `librsvg` dependency

https://github.com/NixOS/nixpkgs/blob/4a48f6ac98bf3b389cc854840bb059b0a9e8241a/pkgs/top-level/all-packages.nix#L394-L396

for `GDK_PIXBUF_MODULE_FILE`. Curiously, it detects `dconf`; and multiple times at that:
```bash
#! /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/h9wqk3nx4h020xrvha2si7y01alk337w-dconf-0.30.1-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/h9wqk3nx4h020xrvha2si7y01alk337w-dconf-0.30.1-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
exec -a "$0" "/nix/store/16khixg577v3f2bdfs30mhj6n8l6hsq2-setup-hook-test/bin/.test-wrapped"  "${extraFlagsArray[@]}" "$@"
```
are setup hooks not propagated any more? If I add `gdk-pixbuf`, `librsvg` will suddenly be picked up:
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "setup-hook-test";
  unpackPhase = ":";
  dontBuild = true;
  buildInputs = [ ];
  nativeBuildInputs = [ wrapGAppsHook gdk_pixbuf ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    touch $out/bin/test
    chmod +x $out/bin/test
    runHook postInstall
  '';
}
```
```bash
#! /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/h9wqk3nx4h020xrvha2si7y01alk337w-dconf-0.30.1-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/h9wqk3nx4h020xrvha2si7y01alk337w-dconf-0.30.1-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GDK_PIXBUF_MODULE_FILE='/nix/store/w073vf5lhf08n1pg77qsinq5qqdaymqy-librsvg-2.44.12/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/ialw7015yr8wm578d4j09fi3ay5hk96c-gtk+3-3.24.5/share/gsettings-schemas/gtk+3-3.24.5:/nix/store/ialw7015yr8wm578d4j09fi3ay5hk96c-gtk+3-3.24.5/share/gsettings-schemas/gtk+3-3.24.5:/nix/store/ialw7015yr8wm578d4j09fi3ay5hk96c-gtk+3-3.24.5/share/gsettings-schemas/gtk+3-3.24.5'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/pfk5qj7gnhjzkmklyns7svdmqqc8afkh-setup-hook-test/bin/.test-wrapped"  "${extraFlagsArray[@]}" "$@"
```
But I guess since `librsvg` is propagated by the hook in `nativeBuildInputs` it will be the native version. We would need to propagate it to offset `-1`. All this bash magic makes my head tumble.
