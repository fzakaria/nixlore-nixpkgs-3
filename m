From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode,vscode-insiders: fix insiders build
Date: Mon, 05 Nov 2018 00:37:31 +0000
Message-ID: <49716.c435724253@nixpkgs.nixlore.dev>
In-Reply-To: <49716@nixpkgs.nixlore.dev>
References: <49716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49716#issuecomment-435724253
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `version` and `channel` variables made me think it was probably at least thought of beforehand, and if you fixed that getting the source would work at least. `isInsiders` is really just suppose to a patch in case you ever use the insidiers version, so it's meant for when you override the src as well, since I don't really think nightly releases are meant for nixpkgs.

```nix
vscodeInsiders = (super.vscode.override {
    isInsiders = true;
  }).overrideAttrs(oldAttrs: rec {
    name = "vscode-insiders-${version}";
    version = "1541336565";

    src = self.pkgs.fetchurl {
      name = "VSCode_latest_linux-x64.tar.gz";
      url = "https://vscode-update.azurewebsites.net/latest/linux-x64/insider";
      sha256 = "0angszy5rp397w3nxa3bqlpylyi9aqdlixzchlg6wlpq9rrzqspy";
    };
  });
```
