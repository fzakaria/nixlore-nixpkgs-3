From: "nthorne" <nthorne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bashdb: init at 4.4-0.92
Date: Sun, 29 Jan 2017 20:38:48 +0000
Message-ID: <22275.rc98362537@nixpkgs.nixlore.dev>
In-Reply-To: <22275.rc98361759@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev> <22275.rc98361759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275#discussion_r98362537
X-GitHub-Login: nthorne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,10 +1,15 @@
>  { stdenv, fetchurl }:
>  
> +let
> +  basename = "bashdb-4.4-0.92";

Really! I did not know that. So, by adding the `rec` keyword, attributes can refer to other attributes within the same set? Are there any drawbacks to using the `rec` keyword, or is it to be preferred over the `let` version that I first wrote?
