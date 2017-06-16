From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarifying default file standards along with the CLI tools?
Date: Fri, 16 Jun 2017 20:54:12 +0000
Message-ID: <26660.c309131741@nixpkgs.nixlore.dev>
In-Reply-To: <26660@nixpkgs.nixlore.dev>
References: <26660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26660#issuecomment-309131741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `release.nix` has no special meaning. It is only used in nixpkgs as a top-file to build nixos images. Some other tools (like nixops and nix) follow the convention in their source code repos. 
* `nix-shell` or `nix shell` will first try to load `shell.nix` and otherwise fall-back to `default.nix`: https://nixos.org/nix/manual/#description-13
* `nix-instantiate` and `nix-build` defaults to `default.nix` if no argument is given: https://nixos.org/nix/manual/#description-12
* There will no subcommand for `nixops` in `nix` in the future. Nixops is independent from nix.

Afaik the behavior of the tools is documented. I do not see, what is missing.
