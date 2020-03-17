From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:13:16 +0000
Message-ID: <82794.rc393910847@nixpkgs.nixlore.dev>
In-Reply-To: <82794.rc393904501@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.rc393904501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393910847
X-GitHub-Login: etu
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

This isn't actually any change except that I moved it around in the file to make it look better (in my opinion).

May be doable, haven't tried.
