From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Tue, 25 Jul 2017 16:49:19 +0000
Message-ID: <27629.rc129361580@nixpkgs.nixlore.dev>
In-Reply-To: <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.patch.e50f3d37e9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129361580
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
> @@ -0,0 +1,301 @@
> [...]
> +  # The paths have been fixed up, and the static archives have been replaced
> +  # with dynamic libraries where presently possible.
> +  #
> +  # At the moment, this doesn't _need_ to be a map that we dynamically create a
> +  # BUILD file from (we could instead just include the contents directly);
> +  # however, this sets us up to be ready if we (or upstream) decide to split
> +  # things into multiple bazel repos, instead of one.
> +  ccTargets = {

imho it would be slightly more clear to call this `cc_libraries` since that is what is generated from it
