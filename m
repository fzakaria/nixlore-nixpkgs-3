From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim module: init
Date: Mon, 10 Oct 2016 22:21:58 +0000
Message-ID: <19438.c252761760@nixpkgs.nixlore.dev>
In-Reply-To: <19438@nixpkgs.nixlore.dev>
References: <19438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19438#issuecomment-252761760
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I moved it to the `programs` namespace and removed the `install` option - thanks :smile:

I additionally changed `mkForce` to `mkOverride 900` so that it produces an error message if both `services.emacs.defaultEditor` and `programs.vim.defaultEditor` are set:

```
error: The option `environment.variables.EDITOR' is defined multiple times, in `/root/nixpkgs/nixos/modules/services/editors/emacs.nix' and `/root/nixpkgs/nixos/modules/programs/vim.nix'.
```
