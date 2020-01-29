From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:31:44 +0000
Message-ID: <78772.rc372492174@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372492174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ecos";
> +  version = "2.0.7.post1";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  # needs ecos submodule, so must be fetchgit vs fetchFromGitHub
> +  src = fetchgit {

fetchFromGit can also fetchsubmodules, although, under the covers it defaults to using fetchgit
