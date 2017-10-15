From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Pipenv, update pew
Date: Sun, 15 Oct 2017 16:46:16 +0000
Message-ID: <30442.rc144724786@nixpkgs.nixlore.dev>
In-Reply-To: <30442.rc144724415@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev> <30442.rc144724415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442#discussion_r144724786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15567,6 +15578,27 @@ in {
>      };
>    };
>  
> +  pipenv = buildPythonPackage rec {

It says:

```
Python packages that do not need to be available for each interpreter version do not belong in this packages set.
```

which means not in `python-packages.nix` at all.

For example `gpodder` is a podcast client written in python and we put it not into `python-packages.nix` since we only need one version of it build against one python version.
Looking at the documentation https://github.com/kennethreitz/pipenv#basic-concepts it seems we also only need one version of `pipenv` for both python2/python3. In that case please add it to `top-level/all-packages.nix`
