From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode is broken
Date: Fri, 22 Apr 2016 11:25:18 +0000
Message-ID: <14890.c213385980@nixpkgs.nixlore.dev>
In-Reply-To: <14890@nixpkgs.nixlore.dev>
References: <14890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14890#issuecomment-213385980
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that works! However:

```
nix-env -f ~/devel/nixpkgs/ -iA pkgsi686Linux.vscode
replacing old ‘vscode-1.0.0’
installing ‘vscode-1.0.0’
error: Package ‘atom-1.6.2’ in ‘/home/jakob/devel/nixpkgs/pkgs/applications/editors/atom/default.nix:58’ is not supported on ‘i686-linux’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```
