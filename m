From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: 1.1.82.0 -> 1.1.85.0
Date: Mon, 10 Dec 2018 15:48:53 +0000
Message-ID: <51672.rc240264542@nixpkgs.nixlore.dev>
In-Reply-To: <51672.rc240257871@nixpkgs.nixlore.dev>
References: <51672@nixpkgs.nixlore.dev> <51672.rc240257871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51672#discussion_r240264542
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/spirv-tools/default.nix b/pkgs/development/tools/spirv-tools/default.nix
> @@ -7,22 +7,22 @@ spirv_sources = {
> [...]
> +    sha256 = "18530mpa030ckjhn78z9vbfd35l5jgh3mg22ra6k8gw8zx4wjhsl";
>    };
>  };
>  
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "spirv-tools-${version}";

This change is fine with me, but I'd like to point out that the release status of these packages is quite strange: we are using a released version of `vulkan-validation-layers`, and that package's source identifies a specific revision of `glslang` to be good. Likewise, `glslang` identifies a specific revision of  `spirv-tools`.

This puts us in a troubling spot, because if we rely on releases of the upstream packages (e.g. `spirv-tools`) rather than revisions identified by the downstream packages (e.g. `vulkan-validation-layers`), things break (I experienced this myself in preparing this little patch). But if we use all the "known good" revisions starting with a downstream package (like `vulkan-validation-layers`) and follow the nixpkgs naming schemes, we will have a bunch of `unstable` versions of things despite these being the "known good" versions required by the downstream packages.

Can we at least get @Ralith to chime in, since they are the maintainer? I am fine with appending `unstable`, but have a very slight preference to not do so because it has an inaccurate connotation. On the other hand, a good consequence of appending `unstable` to these "known good" versions is that it would make room for the released versions if somebody needed them, though this does seem ripe for confusion.
