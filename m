From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 20 Nov 2018 14:17:33 +0000
Message-ID: <49807.c440288396@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-440288396
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc the PR looks really nice! Thanks for your effort.

I have a question regarding this part:

> These extensions are npm packages that after being combined through a package.json must be "compiled" with webpack to produce compressed static files. The npm package dependencies can easily be in the thousands... thanks Javascript leading to about 100MB - 1GB of dependencies that must be compiled for each additional extension added. This step cannot be pure unless we override the jupyterlab package management and handle all of the npm dependencies.

If I understand correctly, jupyterlab is bundled with `jupyter lab build` into one static javascript application that includes all internal node modules and all external extensions. This static jupyterlab bundle is placed somewhere in the current JUPYTERLAB_DIR. One example where jupyterlab is built together with additional extensions outside of its base folder is described here https://github.com/jupyterlab/jupyterlab/issues/4064.

It would be nice to have this as a single `jupyterlabWith` prebundled derivation that can be loaded instantly in a nix shell. Do you see any way to achieving this. Would node2nix help achieving this? Can we define a single `node-packages.nix` that includes all jupyterlab extensions? How did you get to the 100Mb-1Gb estimate?
