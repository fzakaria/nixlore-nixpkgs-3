From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 17:09:49 +0000
Message-ID: <39981.rc198917207@nixpkgs.nixlore.dev>
In-Reply-To: <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev> <39981.patch.17e6b391eb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#discussion_r198917207
X-GitHub-Login: FRidh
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

See also `python.pkgs.requiredPythonModules` although I don't think it is exactly what you are looking for.
