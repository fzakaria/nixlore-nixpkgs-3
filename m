From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minizincide: init at 2.2.3
Date: Sun, 02 Dec 2018 18:20:51 +0000
Message-ID: <51339.rc238108640@nixpkgs.nixlore.dev>
In-Reply-To: <51339.patch.5adde64416b6@nixpkgs.nixlore.dev>
References: <51339@nixpkgs.nixlore.dev> <51339.patch.5adde64416b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51339#discussion_r238108640
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/ide.nix b/pkgs/development/tools/minizinc/ide.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/MiniZincIDE --prefix PATH ":" ${stdenv.lib.makeBinPath [ minizinc ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.minizinc.org/;
> +    description = "IDE for MiniZinc, a medium-level constraint modelling language.";

```suggestion
    description = "IDE for MiniZinc, a medium-level constraint modelling language";
```
(nitpick)
