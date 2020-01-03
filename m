From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] package etesync-dav
Date: Fri, 03 Jan 2020 17:20:31 +0000
Message-ID: <76886.rc362889999@nixpkgs.nixlore.dev>
In-Reply-To: <76886.patch.389f9e9068ad@nixpkgs.nixlore.dev>
References: <76886@nixpkgs.nixlore.dev> <76886.patch.389f9e9068ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76886#discussion_r362889999
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    flake8
> +  ];
> +
> +  # see https://github.com/gruns/furl/issues/121
> +  doCheck = false;

```suggestion
  checkPhase = ''
    pytest -k 'not join'
  '';
```
