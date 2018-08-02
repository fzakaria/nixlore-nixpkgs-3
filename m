From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Thu, 02 Aug 2018 22:12:27 +0000
Message-ID: <44322.rc207391011@nixpkgs.nixlore.dev>
In-Reply-To: <44322.rc207035799@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev> <44322.rc207035799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#discussion_r207391011
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/config.nix b/pkgs/tools/package-management/nix/config.nix
> @@ -0,0 +1,69 @@
> +{ runtimeShell, writeReferencesToFile, runCommand
> +, nix, lib
> +}:
> +
> +{ cfg }:

I could of course (and I'd like this to be more common in nixpkgs) put the module options right next to the Nix package, such that anybody using nixpkgs can use the nice options and what comes with them (type checking, defaults, overridability, merging, etc.), the package would evaluate its own small module system. Then there wouldn't be any duplicated work either, the NixOS module can get the options from the Nix package (as a submodule). This would also work for any other package having a configuration associated with it but the options currently only being usable from NixOS.

Let me know what you think, if people agree I can do this.
