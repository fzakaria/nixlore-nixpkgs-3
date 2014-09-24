From: "thespacepanda" <thespacepanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos does not ensure bashInteractive is installed when the default shell isn't bash
Date: Wed, 24 Sep 2014 18:05:07 +0000
Message-ID: <4260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4260
X-GitHub-Login: thespacepanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue presents itself if your default shell isn't bash (in my case zsh), and you attempt to use nix-shell. Nix-shell only calls bash from the user's PATH, as is explained [here](https://github.com/NixOS/nix/issues/355), and bash is expected to have readline support. However, this is not the case if bash is not the default shell - nixos simply ensures pkgs.bash is installed, not necessarily pkgs.bashInteractive. This is a problem because without readline support nix-shell does not behave as expected (notably the prompt is garbled and arrow key functionality is missing). All of these issues were fixed by me including bashInteractive in environment.systemPackages. It would be nice if nixos defaulted to keeping bashInteractive, even if it isn't the user's default shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4260
