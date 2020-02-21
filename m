From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Fri, 21 Feb 2020 04:57:23 +0000
Message-ID: <73723.rc382397631@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.c80475264f5e@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.c80475264f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382397631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/onqtam/doctest";
> +    description = "The fastest feature-rich C++11/14/17/20 single-header testing framework for \

description should be a concise one-liner
```suggestion
    description = "C++11/14/17/20 single-header testing framework";
```
