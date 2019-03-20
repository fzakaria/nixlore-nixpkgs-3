From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] top-level: Create `pkgs{Build,Host,Target}{Build,Host,Target}`
Date: Wed, 20 Mar 2019 11:43:02 +0000
Message-ID: <57611.rc267297536@nixpkgs.nixlore.dev>
In-Reply-To: <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
References: <57611@nixpkgs.nixlore.dev> <57611.patch.70d71bbbe46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57611#discussion_r267297536
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -70,11 +75,32 @@ let
> [...]
> +  in {
> +    # Here are package sets of from related stages. They are all in the form
> +    # `pkgs{theirHost}{theirTarget}`. For example, `pkgsBuildHost` means their
> +    # host platform is our build platform, and their target platform is our host
> +    # platform. We only care about their host/target platforms, not their build
> +    # platform, because the the former two alone affect the interface of the
> +    # final package; the build platform is just an implementation detail that
> +    # should not leak.

Please put also this into the documentation.
