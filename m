From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] polar-bookshelf: init at 1.0.11
Date: Sat, 03 Nov 2018 17:35:39 +0000
Message-ID: <48610.rc230562040@nixpkgs.nixlore.dev>
In-Reply-To: <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
References: <48610@nixpkgs.nixlore.dev> <48610.patch.a7fb0744af63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48610#discussion_r230562040
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${runtimeLibs}" )
> +  '';
> +
> +  meta = {
> +    homepage = https://getpolarized.io/;
> +    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation.";
> +    license = stdenv.lib.licenses.gpl2Plus;

```suggestion
    license = stdenv.lib.licenses.gpl3;
```

since https://github.com/burtonator/polar-bookshelf/commit/540ebee7be051c5791e7373fe02b66b3a4c62b2a
