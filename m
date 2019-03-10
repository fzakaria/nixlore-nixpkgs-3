From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sun, 10 Mar 2019 09:19:32 +0000
Message-ID: <57123.c471270871@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471270871
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> # simple-2-modules.nix
> with import ./simple-module-generator.nix;
> {
>   imports = [ module1 module2 ];
> }
> ```
> ```
> nix-repl> evalModules { modules = [ ../simple-2-modules.nix ]; }
> { config = «error: The option `error' defined in `/home/danbst/dev/simple-2-modules.nix' does not exist.»; options = { ... }; }
> ```
> Error is not in `simple-2-modules.nix` file.

Well, sure, but it works the same on master and I don't see how this can be fixed using the current NixOS modules infra, if you don't specify `file` nor import the module via a path so that `evalModules` would set `file` for you it will be a "best guess", so to say.
