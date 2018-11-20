From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 20 Nov 2018 14:53:43 +0000
Message-ID: <49807.c440300681@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440300681
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, jupyterlab is bundled with jupyter lab build into one static javascript application that includes all internal node modules and all external extensions. This static jupyterlab bundle is placed somewhere in the current JUPYTERLAB_DIR. 

This is pretty much correct. `JUPYTERLAB_DIR` and the command line option `--appdir` have the same function. Within this directory are several directories. The important ones here are `staging` and `static`. `staging` is the location where all of the `npm` packages are installed into a `node_modules` folder. The staging directory is used for building only and gets quite large (would not need to be included in output of a derivation). The 100 MB - 1 GB is what I got from a minimal install with `ipywidgets` and  the latter is with everything including the kitchen sink installed. `static` is for the compiled `jupyter labextension build` which is never larger than 50 Mb in my experience.

> It would be nice to have this as a single jupyterlabWith prebundled derivation that can be loaded instantly in a nix shell. Do you see any way to achieving this. Would node2nix help achieving this? Can we define a single node-packages.nix that includes all jupyterlab extensions?

This 100%. I would like it too but the blocker is `npm`. For one I am not the most experienced with it so it may have the feature that I am looking for. The issue is that in jupyterlab you want to choose a subset of extensions to install from all extensions. This means that somehow `node2nix` needs to support choosing several packages to include. Did that make any sense? I am not sure I explained it correctly. If that features exists and we added the `npm` packages to `nixpkgs` jupyterlabWith is certainly possible and is what I would want to do.

Are you experienced with `node2nix` and would it support such a capability?
