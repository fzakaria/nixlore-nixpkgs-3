From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Sat, 07 Apr 2018 16:08:53 +0000
Message-ID: <38522.rc179920685@nixpkgs.nixlore.dev>
In-Reply-To: <38522.rc179920638@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev> <38522.rc179920638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#discussion_r179920685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -5,13 +5,16 @@
> [...]
> +  lib = makeExtensible (self: let
> +    callLibs = file: import file { lib = self; };
> +  in with self; {
>  
>      # often used, or depending on very little
>      trivial = callLibs ./trivial.nix;
>      fixedPoints = callLibs ./fixed-points.nix;
> +    inherit fixedPoints;

I excuse my sluggishness
