From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: make extensible
Date: Fri, 06 Apr 2018 20:26:04 +0000
Message-ID: <38522.rc179867128@nixpkgs.nixlore.dev>
In-Reply-To: <38522.patch.bbb20324012a@nixpkgs.nixlore.dev>
References: <38522@nixpkgs.nixlore.dev> <38522.patch.bbb20324012a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38522#discussion_r179867128
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -5,13 +5,16 @@
> [...]
> +  in rec {
>  
> -  lib = rec {
>  
>      # often used, or depending on very little
>      trivial = callLibs ./trivial.nix;
> -    fixedPoints = callLibs ./fixed-points.nix;
> +    inherit fixedPoints;

I’d keep the symmetry with other calls in this module.
