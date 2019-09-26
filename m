From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] thinkfan: 0.9.3 -> 1.0.2 (replaces #55895)
Date: Thu, 26 Sep 2019 13:32:23 +0000
Message-ID: <69375.rc328614425@nixpkgs.nixlore.dev>
In-Reply-To: <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
References: <69375@nixpkgs.nixlore.dev> <69375.patch.e00ce8c983c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69375#discussion_r328614425
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thinkfan/default.nix b/pkgs/tools/system/thinkfan/default.nix
> @@ -1,20 +1,25 @@
> [...]
>  
> -  buildInputs = stdenv.lib.optional smartSupport libatasmart;
> +  nativeBuildInputs = [ cmake pkgconfig ];
>  
> -  cmakeFlags = stdenv.lib.optional smartSupport "-DUSE_ATASMART=ON";
> +  buildInputs = [ libyamlcpp ] ++ stdenv.lib.optional smartSupport libatasmart;
>  
>    installPhase = ''

Last thing, sorry, please do ```runHook preInstall/postInstall``` when you are overriding the whole phase.
