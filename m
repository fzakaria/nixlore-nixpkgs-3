From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 23:15:47 +0000
Message-ID: <19180.rc81480459@nixpkgs.nixlore.dev>
In-Reply-To: <19180.patch.2a194746a534@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev> <19180.patch.2a194746a534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#discussion_r81480459
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
> @@ -15,7 +21,13 @@
>  , ...
>  }@args:
>  
> +assert name != null || pName != null;
> +
>  let
> +  dName =

What does the "d" in `dName` mean here? After thinking about it for a bit, I figure "derivation"? If that's the case, it might be nitpicking, but `drvName` might be a bit clearer.
