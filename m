From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 08 Mar 2021 01:02:23 +0000
Message-ID: <41189.c792395410@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-792395410
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This latest PR (extension 1.03912) works fine here on nixos, using latest vscode 1.53.2, both local instances built from latest nixpkgs as follow:
```bash
$ cd /path/to/latest/nixpkgs
$ nix-build -I nixpkgs=. -E 'with import <nixpkgs> {config={allowUnfree = true;};}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ms-vsliveshare.vsliveshare];}'
$ ./result/bin/code .
```
