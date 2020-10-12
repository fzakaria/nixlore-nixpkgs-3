From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Mon, 12 Oct 2020 12:02:21 +0000
Message-ID: <22789.rc503247665@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.de7a999ff527@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.de7a999ff527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r503247665
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lesscpy/default.nix b/pkgs/development/compilers/lesscpy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ ply six ];
> +
> +  doCheck = false; # Really weird test failures (`nix-build-python2.css not found`)
> +
> +  meta = with stdenv.lib; {
> +    description = "Python LESS Compiler";
> +    homepage    = https://github.com/lesscpy/lesscpy;

```suggestion
    homepage    = "https://github.com/lesscpy/lesscpy";
```
