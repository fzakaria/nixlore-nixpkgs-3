From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 19:30:09 +0000
Message-ID: <39981.rc198959136@nixpkgs.nixlore.dev>
In-Reply-To: <39981.rc198917207@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.rc198917207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198959136
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -0,0 +1,129 @@
> [...]
> +    version = lib.last stripped_parts;
> +    orig_pkgname = lib.init stripped_parts;
> +    pkgname = patch_names (lib.concatStringsSep "_" orig_pkgname);
> +  in pkgname + "-" + version;
> +
> +
> +  # return the names of all dependencies in the transitive closure
> +  transitiveClosure = dep:

I don't 100% understand what that function does. But since I need it to work for *all* packages (non-python), unfortunately I don't think I can use that.
