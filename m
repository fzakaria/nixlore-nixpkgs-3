From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:00:51 +0000
Message-ID: <82794.rc393904501@nixpkgs.nixlore.dev>
In-Reply-To: <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.patch.bec071236a93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393904501
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -235,6 +148,12 @@ let
>        inherit sha256;
>      };
>  
> +    patches = [ ./fix-paths-php7.patch ] ++ extraPatches;
> +
> +    stripDebugList = "bin sbin lib modules";

Any reason why we don't move debugging-symbols into a separate `debug`-output (is usually doable with `separateDebugInfo = true`)?
