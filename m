From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ecos: init at 2.0.7.post1
Date: Thu, 30 Jan 2020 18:36:33 +0000
Message-ID: <78882.rc373121608@nixpkgs.nixlore.dev>
In-Reply-To: <78882.patch.36cea1ca64c8@nixpkgs.nixlore.dev>
References: <78882@nixpkgs.nixlore.dev> <78882.patch.36cea1ca64c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78882#discussion_r373121608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, scipy
> +  # check inputs
> +, nose
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ecos";
> +  version = "2.0.7.post1";

we should avoid dev releases, if there's an import patch, then I would rather that be facilitated through `patches` and `fetchpatch` of the commits
