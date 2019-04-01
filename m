From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JupyterHub doesn't see JupyterLab
Date: Mon, 01 Apr 2019 08:59:34 +0000
Message-ID: <58662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58662
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When JupyterLab has been installed with JupyterHub, the hub should have an URL of the form `http://localhost:8000/user/jluttine/lab` to launch JupyterLab (see https://jupyterlab.readthedocs.io/en/stable/user/jupyterhub.html). However, this doesn't seem to work for some reason although I added `jupyterlab` to `propagatedBuildInputs` of `jupyterhub`.

### Steps to reproduce

Add `jupyterlab` to `propagatedBuildInputs` of `jupyterhub`. (And also `notebook` if you don't have it there already, see #58542.)

Launch nix shell with `nix-shell -p python3Packages.jupyterhub`.

Launch Jupyter Hub with `jupyterhub`.

Open `localhost:8000`in your browser and log in (with your actual Linux username and password).

Try to open URL: `http://localhost:8000/user/jluttine/lab` (replace `jluttine` with your username).

Instead of opening JupyterLab, you'll see 404 error page.

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 19.09.git.1233c8d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58662
