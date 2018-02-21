From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] jupyter: add ijavascript kernel
Date: Wed, 21 Feb 2018 19:49:35 +0000
Message-ID: <35290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35290
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Added the [IJavascript](http://n-riesco.github.io/ijavascript/index.html) Jupyter Notebook kernel to the (so far unmerged) pull request #33673 by @aborsu

I added a `javascript` kernel to `pkgs/development/misc/jupyterKernels/default.nix` which requires the package `nodePackages.ijavascript`.

Following the steps of the npm packaging documentation, I added the `ijavascript` package to `pkgs/development/node-packages/node-packages-v6.json` and added build input overrides in `pkgs/development/node-packages/default-v6.nix` because the package depends on node-gyp and zeromq.
Then I ran the `generate.sh` script. Unfortunately it generated a huge diff of the `node-packages-v?.nix` files.

I tested the updated module with this configuration:
```nix
  services.jupyter = {
    enable = true;
    port = 8465;
    notebookDir = "/var/www/jupyter";
    password = "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'"; # test
  };

  services.nginx = {
    enable = true;
    virtualHosts = {
        "jupyter.mydomain.org" = {
                locations = {
                        "/" = {
                                proxyPass = "http://localhost:8465";
                                proxyWebsockets = true;
                        };
                };
        };
   };
};
```
Both python3 and javascript notebooks run fine.

Note that `proxyWebsockets = true` is required else the browser will fail to connect to the notebook. I discovered it by enabling debug logging in the nixos jupyter service.
NPM dependencies for the notebook need to be installed into the `notebookDir`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35290
base-commit: c9edda809d398244e070e0b2302e6d22abc456a8
