From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell: multiple matplotlib backends are broken
Date: Sun, 12 Oct 2014 15:22:15 +0000
Message-ID: <4500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4500
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following default.nix:
```
{ plotBackend ? "GTK3Cairo", pkgs ? (import <nixpkgs> { }) }:

with pkgs;
with pkgs.lib;

python27Packages.buildPythonPackage rec {

  name = "b0rked-matplotlib";

  src = ./.;

  buildDepends = [
    python27Packages.matplotlib
    python27Packages.pygobject3
    python27Packages.wxPython
    pygobject3
  ];

  buildTools = [ python27 ];

  shellHook = ''
    export PATH=${concatMapStrings (tool: "${tool}/bin:" ) buildTools}$PATH
    export PYTHONPATH=${concatMapStrings (dep: "${dep.out}/lib/python2.7/site-packages:") buildDepends}$PYTHONPATH
    ${busybox}/bin/clear
    cat > ploterr.py <<PY
    import matplotlib
    matplotlib.use('${plotBackend}')
    import matplotlib.pylab as pl
    PY
    python2.7 ploterr.py

 '';

}
```
And calling `nix-shell` gives you:
```
ImportError: Gtk3 backend requires the GObject introspection bindings for Gtk 3 to be installed.
```
Only calling with `nix-shell --argstr plotBackend "WX"` results in a working shell. The GTK3Cairo is just one example, I've fiddled around with the lot of them and only WX gives me a plot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4500
