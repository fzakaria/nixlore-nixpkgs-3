From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hobbits: init at 0.52.0
Date: Fri, 27 Nov 2020 23:48:15 +0000
Message-ID: <84856.rc531808961@nixpkgs.nixlore.dev>
In-Reply-To: <84856.patch.6db220afca0e@nixpkgs.nixlore.dev>
References: <84856@nixpkgs.nixlore.dev> <84856.patch.6db220afca0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84856#discussion_r531808961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/hobbits/default.nix b/pkgs/tools/graphics/hobbits/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    name = "hobbits";
> +    exec = "hobbits";
> +    icon = "hobbits";
> +    desktopName = "Hobbits GUI";
> +  };
> +
> +  buildInputs = stdenv.lib.optional withAutocorrelation fftw;
> +  nativeBuildInputs = [ qmake ] ++ stdenv.lib.optional withAutocorrelation pkgconfig;

```suggestion
  nativeBuildInputs = [ qmake ] ++ stdenv.lib.optional withAutocorrelation pkg-config;
```
