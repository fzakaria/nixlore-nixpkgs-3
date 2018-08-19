From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 21:49:49 +0000
Message-ID: <45323.rc211116282@nixpkgs.nixlore.dev>
In-Reply-To: <45323.patch.de61d0da2038@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev> <45323.patch.de61d0da2038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#discussion_r211116282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ydiff/default.nix b/pkgs/development/tools/ydiff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --replace /bin/sh ${stdenv.shell}
> +  '';
> +
> +  buildInputs = [ docutils pygments ];
> +  propagatedBuildInputs = [ less patchutils ];
> +  checkInputs = [ coverage coreutils git subversion which ];
> +
> +  checkPhase = if isPy3k then ''make test3'' else ''make test'';

Sorry to nitpick, but if it's in a single line, then the `''` quotes aren't needed:
```nix
{
  checkPhase = if isPy3k then "make test3" else "make test";
}
```

:D
