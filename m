From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Tue, 27 Sep 2016 15:45:51 +0000
Message-ID: <18792.rc80725273@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79928943@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79928943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r80725273
X-GitHub-Login: edolstra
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

Well, Nix is not a general purpose language and it's definitely not ideal for parsing stuff. This kind of thing tends to slow down operations like `nix-env -qa` and lead to memory bloat.

BTW, it should be `parse-version.nix`, not `parse_version.nix`.
