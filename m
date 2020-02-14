From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 22:22:47 +0000
Message-ID: <80075.rc379671579@nixpkgs.nixlore.dev>
In-Reply-To: <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.patch.9b2b4afeafbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379671579
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  preBuildPhases = ["preBuildPhase"];
> +  preBuildPhase = ''
> +     unzip $libFlutter
> +     lib=$(mktemp -d)
> +     mv libflutter_engine.so $lib/
> +     export NIX_LDFLAGS="$NIX_LDFLAGS -L$lib"
> +  '';

should just be able to do do
```
  preBuild = ''
     unzip $libFlutter
     lib=$(mktemp -d)
     mv libflutter_engine.so $lib/
     export NIX_LDFLAGS="$NIX_LDFLAGS -L$lib"
  '';
```
