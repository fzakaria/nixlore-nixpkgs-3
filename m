From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Wed, 05 Feb 2020 16:39:46 +0000
Message-ID: <78872.rc375371767@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r375371767
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pyscf";
> +  version = "1.7.0";
> +
> +  # must download from GitHub to get the Cmake & C source files
> +  src = fetchFromGitHub {
> +    owner = pname;

This is a case of *incidental* equality. While `owner` and `repo` happen to be the same as `pname`, they do not *change* together. The  name might change because of a rename while staying in the same repo. Or we might decide to switch to a fork.

Therefore it doesn't make any sense to use `pname` for `owner` and `repo`. It doesn't hurt much either, but it is a bit of a pet-peeve of mine.
