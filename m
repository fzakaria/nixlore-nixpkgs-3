From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Thu, 22 Sep 2016 08:15:42 +0000
Message-ID: <18792.rc79992806@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79928943@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79928943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79992806
X-GitHub-Login: pstn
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

Is there a rule against having a '-' in a package name? I couldn't find any and that would break this implementation. Otherwise there are multiple cases of exactly this use of splitString in nixpkgs already.
