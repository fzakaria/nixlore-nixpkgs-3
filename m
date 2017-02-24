From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hr: init at 1.2
Date: Fri, 24 Feb 2017 20:55:55 +0000
Message-ID: <23153.rc103031368@nixpkgs.nixlore.dev>
In-Reply-To: <23153.patch.0bc4aea966dd@nixpkgs.nixlore.dev>
References: <23153@nixpkgs.nixlore.dev> <23153.patch.0bc4aea966dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23153#discussion_r103031368
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hr/default.nix b/pkgs/applications/misc/hr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LuRsT";
> +    repo = "hr";
> +    rev = version;
> +    sha256 = "162vkip2772jl59lschpinimpg4ssiyg7fq0va5cx4d7wldpqmks";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

While it may work well here, I'm always suspicious about explicit phase listings. In this case, it'd break e.g., passing in additional patches via override. Disabling problematic phases if necessary is generally much more robust, from what I've seen.
