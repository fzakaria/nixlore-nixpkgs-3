From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Thu, 09 Jan 2020 03:56:15 +0000
Message-ID: <73122.rc364550038@nixpkgs.nixlore.dev>
In-Reply-To: <73122.rc364117302@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev> <73122.rc364117302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r364550038
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
> @@ -1,15 +1,26 @@
> [...]
> +    repo = "python-measurement";
> +    rev = version;
> +    sha256 = "1mk9qg1q4cnnipr6xa72i17qvwwhz2hd8p4vlsa9gdzrcv4vr8h9";
>    };
>  
> -  propagatedBuildInputs = [ pbr six sympy ];
> +  postPatch = ''
> +    sed -i 's|use_scm_version=True|version="${version}"|' setup.py

Only if we switch from the `fetchFromGitHub` release tarball to `fetchgit` with `leaveDotGit = true`, I think.

```
LookupError: setuptools-scm was unable to detect version for '/build/source'.

Make sure you're either building from a fully intact git repository or PyPI tarballs. Most other sources (such as GitHub's tarballs, a git checkout without the .git folder) don't contain the necessary metadata and will not work.
```
