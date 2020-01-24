From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2p: init at 0.7.0
Date: Fri, 24 Jan 2020 10:22:29 +0000
Message-ID: <77981.rc370563321@nixpkgs.nixlore.dev>
In-Reply-To: <77981.patch.7e8804127125@nixpkgs.nixlore.dev>
References: <77981@nixpkgs.nixlore.dev> <77981.patch.7e8804127125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77981#discussion_r370563321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +  
> +  nativeBuildInputs = [ poetry ];
> +
> +  buildPhase = ''
> +    export HOME=$TMPDIR
> +    make build
> +  '';

should be:
```
  preBuild = ''
    export HOME=$TMPDIR
  '';
```
the pyproject builder will take care of correct build phase.
