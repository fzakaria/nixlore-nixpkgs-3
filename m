From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode 1.43 breaks default extensions
Date: Tue, 24 Mar 2020 13:29:59 +0000
Message-ID: <83288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83288
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested via home-manager.
my channels are as follows.
```
home-manager https://github.com/rycee/home-manager/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

This won't install the extensions:

```
  programs.vscode = {
    enable = true;
    extensions = with pkgs.vscode-extensions; [
      bbenoist.Nix
      scalameta.metals
    ] 
  };

```

This will install the extensions:
```
  programs.vscode = {
    enable = true;
    extensions = with pkgs.vscode-extensions; [
    ] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
        {
          name = "Nix";
          publisher = "bbenoist";
          version = "1.0.1";
          sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
        }
        {
          name = "metals";
          publisher = "scalameta";
          version = "1.8.4";
          sha256 = "0j64hpbll0mqspvikgg54lh279z1xmvdmmxjy0cf20az8cz19fwf";
        }
        {
          name = "scala";
          publisher = "scala-lang";
          version = "0.3.9";
          sha256 = "0l6zrpp2klqdym977zygmbzf0478lbqmivcxa2xmqyi34c9vwli7";
        }
      ];
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83288
