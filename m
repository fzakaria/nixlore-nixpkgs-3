From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Wed, 26 Jul 2017 00:57:57 +0000
Message-ID: <27629.rc129461723@nixpkgs.nixlore.dev>
In-Reply-To: <27629.rc129365369@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.rc129365369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129461723
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/envoy/default.nix b/pkgs/tools/networking/envoy/default.nix
> @@ -0,0 +1,301 @@
> [...]
> +        skip_protobuf_bzl = True,
> +    )
> +
> +    new_local_repository(
> +        name = "protobuf_bzl",
> +        path = "${protobuf_bzl}",
> +        # We only want protobuf.bzl, so don't support building out of this repo.
> +        build_file_content = "",

@benley The theory is, I think, that bazel will parse the `BUILD` file in that git repo. That comment is originally from the Envoy devs. Whether its really necessary, or just being paranoid, I'm not certain.
