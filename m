From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update tensorflow (1.15.1) to work with glibc 2.3 and bazel_1
Date: Wed, 26 Feb 2020 11:47:51 +0000
Message-ID: <81035.rc384443071@nixpkgs.nixlore.dev>
In-Reply-To: <81035.rc384439867@nixpkgs.nixlore.dev>
References: <81035@nixpkgs.nixlore.dev> <81035.rc384439867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81035#discussion_r384443071
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  , cacert
>  , lib
> +, bazel
>  }:
>  
>  args@{
>    name
> +, bazelVersion ? bazel

Updated, I think this now matches your implementation?
