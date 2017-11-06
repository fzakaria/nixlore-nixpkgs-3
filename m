From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 13:42:37 +0000
Message-ID: <30882.rc149080915@nixpkgs.nixlore.dev>
In-Reply-To: <30882.patch.5664410a728e@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.patch.5664410a728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149080915
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -103,7 +109,9 @@ rec {
>            # any library needed to link the program dynamically at
>            # loader time. ld(1) explains it.
>            buildInputs = [];
> -          propagatedBuildInputs = propagatedBuildInputs ++ buildInputs;
> +          propagatedBuildInputs =
> +            propagatedBuildInputs ++ buildInputs ++ __depsBuildTargetPropagated ++ __depsHostHostPropagated ++ __depsTargetTarget ++
> +            depsBuildBuild ++ depsBuildTarget ++ __depsHostHost ++ __depsBuildBuildPropagated ++ __depsTargetTargetPropagated;

Same here, shouldn't this be a separate PR on top of #29396 ?
