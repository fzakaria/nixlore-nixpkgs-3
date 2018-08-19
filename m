From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 21:34:21 +0000
Message-ID: <45323.rc211115918@nixpkgs.nixlore.dev>
In-Reply-To: <45323.patch.de61d0da2038@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev> <45323.patch.de61d0da2038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#discussion_r211115918
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ydiff/default.nix b/pkgs/development/tools/ydiff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  buildInputs = [ docutils pygments ];
> +  propagatedBuildInputs = [ less patchutils ];
> +  checkInputs = [ coverage coreutils git subversion which ];
> +
> +  checkPhase = lib.optional (!isPy3k) "make test" ++
> +               lib.optional (isPy3k) "make test3";

You can just use
```nix
checkPhase = if isPy3k then ''
  make test3
'' else ''
  make test
''
```
