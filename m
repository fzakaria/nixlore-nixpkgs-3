From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Mon, 05 Nov 2018 22:54:40 +0000
Message-ID: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

**this main comment has been edited to reflect progress**

Anyone who has used `jupyterlab` and `notebooks` has run into the issue of adding kernels and  extensions to the UI. This is tricky because often times the kernels run in a different language e.g. `julia`, `haskell`, etc. Nix can handle this extremely well and would make jupyter notebook installations much easier. This PR provides intructions on a way to "auto-install` kernels and extensions into the nix environment. Any input would be much appreciated. Here is what my research has shown me so far (I dont understand extensions yet where `static` directory is put).

# Jupyter Kernels

The environment variable `JUPYTER_PATH` is a list of `:` separated paths that have a `kernels` directory. Every directory within contains kernels `kernels/<kernel-name>/kernel.json`. Here is an example `kernel.json`.
```json
{
    "argv":["/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3.6m","-m","jupyter_c_kernel","-f","{connection_file}"],
    "display_name":"C",
    "language":"c"
}
```
I would like to automatically add a set of kernels via the `JUPYTER_PATH` variable to the `jupyterlab` and `notebook` packages. Not sure exactly how to do this here is an example of me setting the variable after the fact in a `nix-shell`. It has been show below how to automatically do this but the issue is that kernels exist for many languages not just python. What I have settled on is that `kernel.json` and the images should be included at `share/jupyter/kernels/<kernel-name>/`.

# JupyterLab Extensions

Jupyterlab is the future so I have put the most effort into installation instructions. Additionally `notebook`'s installation paths are not as well documented and often times work without any additional steps. Jupyterlab has a command line option `--app-dir` and environment variable `JUPYTERLAB_DIR` that control where the extensions are installed usually `share/jupyter/lab`. These extensions are `npm` packages that after being combined through a `package.json` must be "compiled" with webpack to produce compressed static files. The npm package dependencies can easily be in the thousands... thanks Javascript leading to about 100MB - 1GB of dependencies that must be compiled for each additional extension added. This step cannot be pure unless we override the jupyterlab package management and handle all of the `npm` dependencies. Currently it seems that `npm` packages are not a good fit for `nixpkgs`. So I have come up with an `unpure` but working way to package jupyterlab extensions. Each package that comes with a jupyterlab extension uses `passthru = { jupyterlabExtensions = [ .... ]; };`. Then we include the following lines
```nix
# make temp directory for extensions
TEMPDIR=$(mktemp -d -p /tmp)
mkdir -p $TEMPDIR
# copy base jupyter lab setup
cp -r ${pkgs.python36Packages.jupyterlab}/share/jupyter/lab/* $TEMPDIR
chmod -R 755 $TEMPDIR

# gather unique jupyterlab extensions
# for each extension
#      jupyter labextension install --no-build --app-dir=$TEMPDIR <extension>
${pkgs.stdenv.lib.concatMapStrings
     (s: "jupyter labextension install --no-build --app-dir=$TEMPDIR ${s}; ")
     (pkgs.lib.unique
       ((pkgs.lib.concatMap
           (d: pkgs.lib.attrByPath ["passthru" "jupyterlabExtensions"] [] d)
           buildInputs) ++ additionalExtensions))  }
# finally build jupyterlab npm extensions with webpack
jupyter lab build --app-dir=$TEMPDIR

# start jupyterlab service
jupyter lab --app-dir=$TEMPDIR
```
# Working Example with 20 jupyerlab extension + 4 kernels (c, python, go, ansible)

All that needs to be edited by user is `kernels`, `additionalExtensions`, and `buildInputs`. The rest is automatic and will launch a jupyterlab instance for you.

`shell.nix`
```nix
{ pkgs ? import <nixpkgs> {}, pythonPackages ? pkgs.python36Packages }:

let kernels = [
      pkgs.python36Packages.ansible-kernel
      pythonPackages.jupyter-c-kernel
      pkgs.gophernotes
    ];

    additionalExtensions = [
      "@jupyterlab/toc"
      "@jupyterlab/fasta-extension"
      "@jupyterlab/geojson-extension"
      "@jupyterlab/katex-extension"
      "@jupyterlab/mathjax3-extension"
      "@jupyterlab/plotly-extension"
      "@jupyterlab/vega2-extension"
      "@jupyterlab/vega3-extension"
      "@jupyterlab/xkcd-extension"
      "jupyterlab-drawio"
      "@jupyterlab/hub-extension"
      "jupyterlab_bokeh"
    ];
in
pkgs.mkShell rec {
  buildInputs = [
    ### Base Packages
    pythonPackages.jupyterlab pkgs.nodejs

    ### Extensions
    pythonPackages.ipywidgets
    pythonPackages.ipydatawidgets
    pythonPackages.ipywebrtc
    pythonPackages.pythreejs
    pythonPackages.ipyvolume
    pythonPackages.jupyterlab-git
    pythonPackages.jupyterlab-latex
    pythonPackages.ipyleaflet
    pythonPackages.ipympl
  ] ++ kernels;

  shellHook = ''
    TEMPDIR=$(mktemp -d -p /tmp)
    mkdir -p $TEMPDIR
    cp -r ${pkgs.python36Packages.jupyterlab}/share/jupyter/lab/* $TEMPDIR
    chmod -R 755 $TEMPDIR
    echo "$TEMPDIR is the app directory"

    # kernels
    export JUPYTER_PATH="${pkgs.lib.concatMapStringsSep ":" (p: "${p}/share/jupyter/") kernels}"

# labextensions
${pkgs.stdenv.lib.concatMapStrings
     (s: "jupyter labextension install --no-build --app-dir=$TEMPDIR ${s}; ")
     (pkgs.lib.unique
       ((pkgs.lib.concatMap
           (d: pkgs.lib.attrByPath ["passthru" "jupyterlabExtensions"] [] d)
           buildInputs) ++ additionalExtensions))  }
jupyter lab build --app-dir=$TEMPDIR

# start jupyterlab
jupyter lab --app-dir=$TEMPDIR
  '';

}
```
###### Things done

Not all of these kernels work currently (gnuplot, zeus-cling)

Adding four kernels:
  - [X] [jupyter_c_kernel](https://github.com/brendan-rius/jupyter-c-kernel) (C)
  - [X] [ansible_kernel](https://github.com/ansible/ansible-jupyter-kernel) (ansible)
  - [X] [gophernotes](https://github.com/gopherdata/gophernotes) (Go)

Want to add extension support for python/jupyterlab extension:
  - ipywebrtc (webrtc in jupyterlab)
  - pythreejs (three.js in jupyterlab)
  - ipyvolume (3d volumetric rendering in jupyterlab(
  - jupyterlab-latex (latex document editing in jupyterlab)
  - ipywidgets (widgets alot of packages depend on this one)
  - jupyterlab-git (git support)
  - ipyleaflet (leaflet extension)
  - ipympl (matplotlib extension)
  - ipydatawidgets (A set of widgets to help facilitate reuse of large datasets)

This will require input on how to properly include extensions and kernels within `jupyter` derivations.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49807
base-commit: 0b3f50f844e2a6b507b18d7c5259bb850b382f87
