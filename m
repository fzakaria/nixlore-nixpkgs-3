From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 17:58:58 +0000
Message-ID: <21415.rc96040792@nixpkgs.nixlore.dev>
In-Reply-To: <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.patch.abaf790ea915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r96040792
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # Adds the stdenv to the arguments, and sticks in it the previous stage for
> +  # debugging purposes.
> +  folder = stageFun: finalSoFar: let
> +    args = stageFun finalSoFar;
> +    inherit (args) stdenv;
> +  in
> +    if args.__raw or false
> +    then args

Should maybe document somewhere that this function doesn't add `__bootPackages` when `__raw == true`
