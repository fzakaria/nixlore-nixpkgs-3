From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Sun, 22 Mar 2020 18:34:22 +0000
Message-ID: <82932.rc396126286@nixpkgs.nixlore.dev>
In-Reply-To: <82932@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r396126286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -31,26 +30,44 @@ rec {
> [...]
> +                  else
> +                    if isFunction v
> +                    then err "functions" v
> +                      # let’s not talk about floats. There is no sensible `toString` for them.
> +                    else
> +                      if isFloat v
> +                      then err "floats" v
> +                      else err "this value is" (toString v);

Storage space for some cheese :cheese:
