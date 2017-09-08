From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: revamp the providers list
Date: Fri, 08 Sep 2017 00:23:21 +0000
Message-ID: <29097.rc137686367@nixpkgs.nixlore.dev>
In-Reply-To: <29097.patch.0bd7b211f31f@nixpkgs.nixlore.dev>
References: <29097@nixpkgs.nixlore.dev> <29097.patch.0bd7b211f31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29097#discussion_r137686367
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/providers/default.nix b/pkgs/applications/networking/cluster/terraform/providers/default.nix
> @@ -1,12 +1,18 @@
> [...]
> +
> +  importDirs = importer: path:
> +    let
> +      files = builtins.readDir path;
> +      dirs = lib.filterAttrs (k: v: v == "directory") files;
> +      importDir = dir: _: { name = builtins.baseNameOf dir; value = importer (path + "/${dir}"); };
> +    in
> +      lib.mapAttrs' importDir dirs;

@copumpkin what do you think of this method of importing a bunch of derivations? the `importer` could also be a `callPackage`
