From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 20 Oct 2020 12:02:34 +0000
Message-ID: <85810.rc508442290@nixpkgs.nixlore.dev>
In-Reply-To: <85810.r512629384@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.r512629384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r508442290
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, lib
> +, pysha3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crytic-compile";
> +  version = "0.1.9";
> +  disabled = isPy27;

What is the actual python version that doesn't work? e.g does python3.5 work? Maybe use ``pythonOlder "3.5"`` then. This is a personal preference thing, that IMHO people should be able to build the package with python3.5 if they really wanted (though that's unlikely in practice).
