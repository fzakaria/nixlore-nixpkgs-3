From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Mon, 28 May 2018 06:53:53 +0000
Message-ID: <41149.rc191124775@nixpkgs.nixlore.dev>
In-Reply-To: <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev> <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#discussion_r191124775
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -169,7 +182,24 @@ def _get_latest_version_pypi(package, extension, current_version, target):
>      return version, sha256
>  
>  
> -def _get_latest_version_github(package, extension, current_version, target):
> +def _get_latest_version_github(text, package, extension, current_version, target):

Could you add a docstring, and explain in it how this function roughly works (that is, combination of `PyGithub` and `nix-prefetch-github`).
