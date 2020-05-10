From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 16:52:51 +0000
Message-ID: <87495.rc422670329@nixpkgs.nixlore.dev>
In-Reply-To: <87495.patch.47c0855060db@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.patch.47c0855060db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422670329
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/src
> +    cp -r * $out/src
> +
> +    mkdir -p $out/bin
> +    makeWrapper "${python3.withPackages(ps: [ps.lxml])}/bin/python3" \

Style: add a single space after withPackages, like this: `withPackages (ps:`.

You can also ask nix for the interpreter directly, instead of appending `/bin/python3`:

```
(python3.withPackages (ps: [ ps.lxml ])).interpreter
```
