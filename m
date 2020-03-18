From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Wed, 18 Mar 2020 18:35:31 +0000
Message-ID: <82410.rc394560217@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r394560217
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    url = "https://github.com/GuillaumeDesforges/scikit-survival";
> +    rev = "a181b739500ba3a6c8553052dfefaca42ac501cd";
> +    deepClone = true;  # submodules required
> +    leaveDotGit = true;  # required for setuptools_cm
> +
> +    # warning : might not be deterministic, see https://github.com/NixOS/nixpkgs/issues/8567
> +    sha256 = "0nf8ghs6xgqrxbsvy0vgm0wdw7y6x69zvac7hh9rh3gqygiyfkqc";
> +  };

this likely isn't needed if you do:
```
  postPatch = ''
    substituteInPlace setup.py \
      --replace "use_scm_version=True," 'version="${version}",'
  '';
