From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell can't find ghc-pkg
Date: Fri, 21 Sep 2018 15:45:23 +0000
Message-ID: <47135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47135
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've been trying to use the jupyter.service with the ihaskell kernel as explained in https://github.com/NixOS/nixpkgs/issues/45697.
I managed to get a working install but this was hard to come up with so I thought I could have ihaskell write a kernel.json and have jupyter configured via this:

```
let
  haskellEnv = pkgs.haskellPackages.ghcWithHoogle (self: [
          self.ihaskell
          (pkgs.haskell.lib.doJailbreak self.ihaskell-blaze)
          (pkgs.haskell.lib.doJailbreak self.ihaskell-diagrams)
          (pkgs.haskell.lib.doJailbreak self.ihaskell-display)
          # self.netlink
        ]);  
        
  ihaskellKernel = pkgs.runCommand "ihaskellKernel" {
        buildInputs = [ pkgs.jupyter]; } ''
    export HOME=/tmp
    ${haskellEnv}/bin/ihaskell install --prefix=$out 
  '';
in
  services.jupyter = {
    kernels= {
          haskell = builtins.fromJSON (builtins.readFile "${ihaskellKernel}/share/jupyter/kernels/haskell/kernel.json");
}
}
```

the share/jupyter/kernels/haskell/kernel.json looks like                                                                                                           
`{"display_name":"Haskell","argv":["/nix/store/rz2wd0y7867v1pvfm8kb7jf203hm3m99-ghc-8.4.3-with-packages/bin/ihaskell","kernel","{connection_file}","--ghclib","/nix/store/5z8gx1bjw5s0q96n191k0a8caqr4r580-ghc-8.4.3/lib/ghc-8.4.3","+RTS","-M3g","-N2","-RTS"],"language":"haskell"}`

but then once I launch jupyter I see `journalctl -b -u jupyter.service` 
```
sept. 21 19:30:53 jedha jupyter-notebook[750]: [W 19:30:53.433 NotebookApp] 404 GET /nbextensions/widgets/notebook/js/extension.js?v=20180921142945 (::1) 22.93ms referer=http://lo>
sept. 21 19:30:53 jedha jupyter-notebook[750]: ihaskell:
sept. 21 19:30:53 jedha jupyter-notebook[750]: Ran commands:
sept. 21 19:30:53 jedha jupyter-notebook[750]: ghc-pkg check
sept. 21 19:30:53 jedha jupyter-notebook[750]: which ghc-pkg
sept. 21 19:30:53 jedha jupyter-notebook[750]: Exception: user error (shelly did not find ghc-pkg in the PATH: /nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin:/nix/s>
sept. 21 19:30:56 jedha jupyter-notebook[750]: [I 19:30:56.384 NotebookApp] KernelRestarter: restarting kernel (1/5), new random ports
sept. 21 19:30:56 jedha jupyter-notebook[750]: ihaskell:
sept. 21 19:30:56 jedha jupyter-notebook[750]: Ran commands:
sept. 21 19:30:56 jedha jupyter-notebook[750]: ghc-pkg check
sept. 21 19:30:56 jedha jupyter-notebook[750]: which ghc-pkg
sept. 21 19:30:56 jedha jupyter-notebook[750]: Exception: user error (shelly did not find ghc-pkg in the PATH: /nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin:/nix/s>
sept. 21 19:30:59 jedha jupyter-notebook[750]: [I 19:30:59.397 NotebookApp] KernelRestarter: restarting kernel (2/5), new random ports
sept. 21 19:30:59 jedha jupyter-notebook[750]: ihaskell:
sept. 21 19:30:59 jedha jupyter-notebook[750]: Ran commands:
sept. 21 19:30:59 jedha jupyter-notebook[750]: ghc-pkg check
sept. 21 19:30:59 jedha jupyter-notebook[750]: which ghc-pkg
sept. 21 19:30:59 jedha jupyter-notebook[750]: Exception: user error (shelly did not find ghc-pkg in the PATH: /nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin:/nix/s>
sept. 21 19:31:02 jedha jupyter-notebook[750]: [I 19:31:02.407 NotebookApp] KernelRestarter: restarting kernel (3/5), new random ports
sept. 21 19:31:02 jedha jupyter-notebook[750]: ihaskell:
sept. 21 19:31:02 jedha jupyter-notebook[750]: Ran commands:
sept. 21 19:31:02 jedha jupyter-notebook[750]: ghc-pkg check
sept. 21 19:31:02 jedha jupyter-notebook[750]: which ghc-pkg
sept. 21 19:31:02 jedha jupyter-notebook[750]: Exception: user error (shelly did not find ghc-pkg in the PATH: /nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin:/nix/s>
sept. 21 19:31:05 jedha jupyter-notebook[750]: [I 19:31:05.419 NotebookApp] KernelRestarter: restarting kernel (4/5), new random ports
sept. 21 19:31:05 jedha jupyter-notebook[750]: ihaskell:
sept. 21 19:31:05 jedha jupyter-notebook[750]: Ran commands:
sept. 21 19:31:05 jedha jupyter-notebook[750]: ghc-pkg check
sept. 21 19:31:05 jedha jupyter-notebook[750]: which ghc-pkg
sept. 21 19:31:05 jedha jupyter-notebook[750]: Exception: user error (shelly did not find ghc-pkg in the PATH: /nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin:/nix/s>
sept. 21 19:31:08 jedha jupyter-notebook[750]: [W 19:31:08.432 NotebookApp] KernelRestarter: restart failed

```

ghc-pkg is present in the haskell environment haskellEnv bin folder but it's not added to PATH.
It seems like haskell should wrap binaries a bit more like python does ? to set GHC_* variables so that ihaskell can find ghc-pkg


## Technical details

nixos-unstable with an alias    ` display_name = displayName;` in kernel-options.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47135
