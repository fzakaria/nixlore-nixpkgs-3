From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vscode backports
Date: Fri, 14 Dec 2018 14:43:07 +0000
Message-ID: <52043.c447345377@nixpkgs.nixlore.dev>
In-Reply-To: <52043@nixpkgs.nixlore.dev>
References: <52043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52043#issuecomment-447345377
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went ahead in tested this in a vm with xfce with
```nix
environment.systemPackages = [ 
    (pkgs.vscode-with-extensions.override {
      vscodeExtensions = with pkgs.vscode-extensions; [
        bbenoist.Nix
        ms-python.python
        ms-vscode.cpptools
        WakaTime.vscode-wakatime
      ];
    })
  ];
```
Also without the extensions.
Everything works as expected :+1: 

@Mic92 Do you think we need a darwin tester?
