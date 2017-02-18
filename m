From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (reverted)
Date: Sat, 18 Feb 2017 01:50:29 +0000
Message-ID: <22890.rc101879861@nixpkgs.nixlore.dev>
In-Reply-To: <22890.rc101732854@nixpkgs.nixlore.dev>
References: <22890@nixpkgs.nixlore.dev> <22890.rc101732854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22890#discussion_r101879861
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -75,6 +75,12 @@ let
>      isUnfree (lib.lists.toList attrs.meta.license) &&
>      !allowUnfreePredicate attrs;
>  
> +  allowInsecurePredicate = x: builtins.elem x.name (config.permittedInsecurePackages or []);

👍 fixed
