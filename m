From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: allow using vscode extensions
Date: Thu, 26 Dec 2019 09:55:13 +0000
Message-ID: <76494.c569027480@nixpkgs.nixlore.dev>
In-Reply-To: <76494@nixpkgs.nixlore.dev>
References: <76494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76494#issuecomment-569027480
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work for me. I have configured it in /etc/nixos/configuration.nix as:
```
(nixpkgs-vscode.vscode-with-extensions.override {
      vscodeExtensions = with nixpkgs-vscode.vscode-extensions; [
        scala-lang.scala
        scalameta.metals
      ];
    })
    (nixpkgs-vscode.vscode-with-extensions.override {
      vscode = nixpkgs-vscode.vscodium;
      vscodeExtensions = with nixpkgs-vscode.vscode-extensions; [
        scala-lang.scala
        scalameta.metals
      ];
    })
```
Perhaps that's not the expected way to do it?
