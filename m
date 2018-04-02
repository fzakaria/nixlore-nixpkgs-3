From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Mon, 02 Apr 2018 05:55:31 +0000
Message-ID: <33673.c377861539@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-377861539
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased (since the current PR  has a network manager related problem) and managed to get a sagemath kernel working. I wonder if instead we could not change `displayName` by `display_name` as some packages already write their kernelspec to a json file (for instance "sage"), so we just have to read the json file (had to concat the missing "language" attribute though but that can be fixed in sage)
```
    kernels= {

      sage = let 
        kernel= builtins.fromJSON (builtins.readFile (pkgs.sage + "/share/jupyter/kernels/sagemath/kernel.json")) // {
          language="python";
        };
          env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
                    ipykernel
                    pandas
                    scikitlearn
                  ]));
        in 
        kernel;
```
