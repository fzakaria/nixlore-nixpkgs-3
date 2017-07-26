From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Envoy: init at 1.3.0
Date: Wed, 26 Jul 2017 02:50:58 +0000
Message-ID: <27629.rc129472158@nixpkgs.nixlore.dev>
In-Reply-To: <27629.rc129365369@nixpkgs.nixlore.dev>
References: <27629@nixpkgs.nixlore.dev> <27629.rc129365369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629#discussion_r129472158
X-GitHub-Login: benley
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

Hrm, ok.  It's certainly not harmful the way you have it, I was just wondering.
