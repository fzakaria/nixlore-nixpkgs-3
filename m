From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: add updateScript to passthru
Date: Sat, 24 Nov 2018 12:47:01 +0000
Message-ID: <50983.rc236041527@nixpkgs.nixlore.dev>
In-Reply-To: <50983.patch.56a0ed18d484@nixpkgs.nixlore.dev>
References: <50983@nixpkgs.nixlore.dev> <50983.patch.56a0ed18d484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50983#discussion_r236041527
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -106,4 +108,13 @@ toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
> [...]
> -}))
> +}));
> +
> +passthru = {
> +  updateScript = let
> +    filename = builtins.head (lib.splitString ":" self.meta.position);
> +  in writeScript "update-python" ''
> +    ${update-python-libraries} ${filename} --commit

will have to disable committing in case we run concurrently with https://github.com/NixOS/nixpkgs/pull/50977
