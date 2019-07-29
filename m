From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2019.6.22090 -> 2019.6.24221
Date: Mon, 29 Jul 2019 08:17:27 +0000
Message-ID: <65541.r267629039@nixpkgs.nixlore.dev>
In-Reply-To: <65541@nixpkgs.nixlore.dev>
References: <65541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65541#pullrequestreview-267629039
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you need to update the language server also, as the following expression fails to build for me
```nix
with import ./. {};

let

  test-vscode = (pkgs.vscode-with-extensions.override {
    vscodeExtensions = with pkgs.vscode-extensions; [
      ms-python.python
    ];
  });

in test-vscode
```

```
curl: (22) The requested URL returned error: 404
error: cannot download Python-Language-Server-linux-x64.0.2.82.nupkg from any mirror
```
