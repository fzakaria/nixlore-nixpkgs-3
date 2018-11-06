From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 06 Nov 2018 16:17:08 +0000
Message-ID: <49807.c436312063@nixpkgs.nixlore.dev>
In-Reply-To: <49807@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#issuecomment-436312063
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had not seen that before and thank you for pointing that out! However, I see some issues with declaring this in `nixos` modules in that only `nixos` can use that. Ideally I would like to say "start a jupyter notebook with these 3 kernels (julia, C, and python) and these 3 extensions (ipywidget, ipyvolume, jupyterlab-drawio)" for example in any linux distribution. This currently is not possible and a pain point I have had with jupyter. Welcome to any ideas. 

I have learned that the `JUPYTER_PATH` environment variable can point to each kenel `json` definition and `JUPYTERLAB_DIR` points to the javascript extensions static files. This will require a meta package or something to collect all of the extensions in one location and set `JUPYTER_PATH` correctly.
