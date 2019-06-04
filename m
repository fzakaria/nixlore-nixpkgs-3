From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inter: 3.5 -> 3.7
Date: Tue, 04 Jun 2019 05:59:00 +0000
Message-ID: <62352.rc290135627@nixpkgs.nixlore.dev>
In-Reply-To: <62352.rc289597495@nixpkgs.nixlore.dev>
References: <62352@nixpkgs.nixlore.dev> <62352.rc289597495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62352#discussion_r290135627
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/inter/default.nix b/pkgs/data/fonts/inter/default.nix
> @@ -1,7 +1,7 @@
>  { lib, fetchzip }:
>  
>  let
> -  version = "3.5";
> +  version = "3.7";
>  in fetchzip {
>    name = "inter-${version}";

Update:

* fetchzip does not seem to support `pname` (nor does it accept `version` attribute, which also is a bit of a long-standing "quirk" motivating the `let version = "x.y.z"; in fetchzip ...` pattern.
* upstream's repo is indeed of the sort I describe, so no fetchFromGitHub here without also deciding to build the font ourselves which I'd prefer not to do in general especially for carefully managed build pipelines like they appear to use -- hard to replicate in a nix-y way and quite likely to end up with slightly different and probably inferior results.  However if someone wants to make this happen I'm not outright against it and would be happy to move to that after review.
