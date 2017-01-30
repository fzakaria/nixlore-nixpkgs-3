From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Mon, 30 Jan 2017 05:24:49 +0000
Message-ID: <21268.rc98381371@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc98373762@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc98373762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r98381371
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -65,7 +65,7 @@ let
>    splicedPackages =
>      if actuallySplice
>      then splicer defaultBuildScope defaultRunScope
> -    else pkgs // pkgs.xorg;
> +    else import ./build-wrappers.nix pkgs // pkgs.xorg;

Yes thanks. Though that file is still broken in other ways.

@nbp how do you think we ought to do this booting with overlays? I'm thinking probably prepend build wrappers overlay on all but final stage. That doesn't properly enforce the invariant that the wrappers are only in `buildPackages`, but should be good enough for now.
