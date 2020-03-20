From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add hashdeep 4.4 package
Date: Fri, 20 Mar 2020 10:53:29 +0000
Message-ID: <81492.rc395560964@nixpkgs.nixlore.dev>
In-Reply-To: <81492.patch.091bd1e65ad6@nixpkgs.nixlore.dev>
References: <81492@nixpkgs.nixlore.dev> <81492.patch.091bd1e65ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81492#discussion_r395560964
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashdeep/default.nix b/pkgs/tools/security/hashdeep/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A set of cross-platform tools to compute hashes.";
> +    homepage = "https://github.com/jessek/hashdeep";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux ++ freebsd ++ openbsd ++ darwin;

```suggestion
    platforms = with platforms; linux ++ freebsd ++ openbsd;
```
