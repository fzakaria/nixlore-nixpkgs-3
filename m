From: "u-quark" <u-quark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> 0.28.0
Date: Tue, 23 Jul 2019 09:48:35 +0000
Message-ID: <65277.rc306227748@nixpkgs.nixlore.dev>
In-Reply-To: <65277.rc306220890@nixpkgs.nixlore.dev>
References: <65277@nixpkgs.nixlore.dev> <65277.rc306220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65277#discussion_r306227748
X-GitHub-Login: u-quark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/buildtools/default.nix b/pkgs/development/tools/build-managers/bazel/buildtools/default.nix
> @@ -1,16 +1,16 @@
> [...]
> -    owner = "bazelbuild";
> -    repo = "buildtools";
> -    rev = "55b64c3d2ddfb57f06477c1d94ef477419c96bd6";
> -    sha256 = "0n6q8pkgy3vvmwyrxvkmjfbcxc31i31czg2bjdzq7awwrr4fdbwy";
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/bazelbuild/buildtools";
> +    sha256 = "1d8zjgbg77sk27cz9pjz1h6ajwxqmvdzqgwa2jbh6iykibhpadq0";

@Profpatsch  I am trying to keep as much of the derivation returned from go2nix.
