From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sun, 02 Oct 2016 06:10:08 +0000
Message-ID: <19117.rc81464984@nixpkgs.nixlore.dev>
In-Reply-To: <19117.rc81446817@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev> <19117.rc81446817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#discussion_r81464984
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/linenoise/default.nix b/pkgs/development/libraries/linenoise/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv.mkDerivation rec {
> +    name = "linenoise-${version}";
> +    version = "1.0.10";  # Its version 1.0 plus 10 commits
> +
> +    src = fetchFromGitHub {
> +      owner = "antirez";
> +      repo = "linenoise";
> +      rev = "c894b9e59f02203dbe4e2be657572cf88c4230c3";

The thing is that I kind of invented the version number. The only tag on the repo is "1.0", but it's 10 commits away of `head`, hence the `1.0.10` version.I hope it's ok with you?
