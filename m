From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use nix 2.0 commands in nixos-rebuild
Date: Sun, 26 Aug 2018 01:40:21 +0000
Message-ID: <45595.c416007759@nixpkgs.nixlore.dev>
In-Reply-To: <45595@nixpkgs.nixlore.dev>
References: <45595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45595#issuecomment-416007759
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What could happen is build a command for `nix` using the plugin system introduced in nix 2.0, which can have deeper integration within nix, thus hoist up important information as necessary when/if the build fails (hopefully). Instead of having `nixos-rebuild` be a wrapper around the nix ecosystem, the new tooling could integrate more deeply *without being part of `nix` itself*.

Caveat: I do not have any special knowledge, only superficial knowledge about the plugin system, about [as much as described in the manual](https://nixos.org/nix/manual/)

> Nix can now be extended with plugins. See the documentation of the plugin-files option for more details.

> `plugin-files`  
> A list of plugin files to be loaded by Nix. Each of these files will be dlopened by Nix, allowing them to affect execution through static initialization. In particular, these plugins may construct static instances of RegisterPrimOp to add new primops or constants to the expression language, RegisterStoreImplementation to add new store implementations, **RegisterCommand to add new subcommands to the nix command**, and RegisterSetting to add new nix config settings. See the constructors for those types for more details.
> 
> Since these files are loaded into the same address space as Nix itself, they must be DSOs compatible with the instance of Nix running at the time (i.e. compiled against the same headers, not linked to any incompatible libraries). They should not be linked to any Nix libs directly, as those will be available already at load time.
> 
> If an entry in the list is a directory, all files in the directory are loaded as plugins (non-recursively).
