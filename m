From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 08:47:44 +0000
Message-ID: <53733.rc246674394@nixpkgs.nixlore.dev>
In-Reply-To: <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246674394
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, postgresql }:
> +
> +buildPythonPackage rec {
> +  pname = "pgsanity";
> +  version = "0.2.9";
> +  rev = "3bd391be1c5f0e2ce041652bdaf1d6b54424c6d8";
> +
> +  src = fetchFromGitHub {

You may want to use `fetchPypi` here. If there's a certain reason why you decided to use the GitHub tarball, please leave a comment to avoid that anyone in the future hits that issue.
