From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Tue, 27 Sep 2016 15:51:26 +0000
Message-ID: <18792.rc80726670@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79928943@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79928943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r80726670
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/parse_version.nix b/pkgs/development/interpreters/ruby/parse_version.nix
> @@ -0,0 +1,91 @@
> +# Contains the ruby version heuristics
> +{ lib }:
> +with lib;
> +let
> +  parseVersion = versionStr:
> +    let
> +      pair = splitString "-" versionStr;

Okay, I'll refactor this to `ruby-version.nix` and not do the parsing.
