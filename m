From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: init at 1.5
Date: Sun, 20 Jan 2019 22:26:14 +0000
Message-ID: <54388.rc249298615@nixpkgs.nixlore.dev>
In-Reply-To: <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
References: <54388@nixpkgs.nixlore.dev> <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54388#discussion_r249298615
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  pathAdd = makeSearchPath "bin" [ xdg_utils file coreutils ];
> +  buildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/man/man1,share/doc/fff}
> +    mv ${name} $out/bin

Please use just `fff` here instead of `${name}`.

Also
```
mkdir $out/foo
mv bar $out/foo
```
can be replaced with
```
install -D bar "$out"/foo/bar
```
