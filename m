From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 20:04:36 +0000
Message-ID: <578640.rc4919403033@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.bfd532044cd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4919403033
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,157 @@
> [...]
> +        if pname == null || version == null then
> +          throw "fetchGoModules requires either a `name`, or both `pname` and `version`"
> +        else if goSum == null then
> +          "${pname}-${version}-go-modules"
> +        else
> +          # If "goSum" is supplied then it can cause the vendor directory to rebuild.
> +          # Attach the hash name of the "go.sum" file so we can rebuild when it changes.
> +          "${pname}-${version}-go-modules-${(lib.removeSuffix "-go.sum" (lib.removePrefix "${builtins.storeDir}/" goSum))}",

Nit - these `removePrefix` calls should be moved to toplevel and partially applied. Lib functions should also be inherited.
