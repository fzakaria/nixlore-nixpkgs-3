From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinnwand: init at 1.1.0
Date: Wed, 27 May 2020 18:56:57 +0000
Message-ID: <88995.rc431371274@nixpkgs.nixlore.dev>
In-Reply-To: <88995.patch.ff4597801a1c@nixpkgs.nixlore.dev>
References: <88995@nixpkgs.nixlore.dev> <88995.patch.ff4597801a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88995#discussion_r431371274
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pinnwand/default.nix b/pkgs/servers/pinnwand/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  # tests are only available when fetching from GitHub, where they in turn don't have a setup.py :(
> +  doCheck = false;
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    # https://github.com/supakeen/pinnwand/blob/master/.pre-commit-config.yaml
> +    python -m pytest -q
> +  '';

```suggestion
  # tests are only available when fetching from GitHub, where they in turn don't have a setup.py :(
  # ensure that executable is able to import dependencies correctly
  checkPhase = ''
    $out/bin/pinnwand --help > /dev/null
  '';
```
