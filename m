From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Tue, 29 May 2018 16:45:11 +0000
Message-ID: <33673.c392846733@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-392846733
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aborsu I think I will soon use this as a template to create a Jupyterlab service and it occurred to me that if that would go in `nixos/modules/services/development/jupyterlab/default.nix` then it would make sense for `kernel-options.nix` to live somewhere else, maybe:

```
jupyter/default.nix
jupyterlab/default.nix
jupyterhub/default.nix
jupyterkernels/default.nix      # = kernel-options.nix
```
Alternatively we can have:
```
jupyter/
 |-default.nix
 |-kernels/default.nix          #  or just kernel-options.nix
 |-hub/default.nix
 |-lab/default.nix
```
 or is this a bit awkward?
