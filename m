From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Wed, 18 Nov 2020 19:26:35 +0000
Message-ID: <64319.rc526361302@nixpkgs.nixlore.dev>
In-Reply-To: <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.patch.8c36b50a23bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r526361302
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # (for jupyter-cling-kernel)
> +  flags = [
> +    "-nostdinc"
> +    "-nostdinc++"
> +    "-I" "${gcc-unwrapped}/include/c++/9.3.0"
> +    "-I" "${unwrapped}/include"
> +    "-I" "${glibc.dev}/include"
> +    "-I" "${gcc-unwrapped}/include/c++/9.3.0/x86_64-unknown-linux-gnu"

```suggestion
    "-I" "${gcc-unwrapped}/include/c++/${gcc-unwrapped.version}/$(${gcc-unwrapped}/bin/gcc -dumpmachine)"
```
