From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.0
Date: Thu, 23 Apr 2026 23:41:46 +0000
Message-ID: <411219.rc3134581202@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r3134581202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260423234146.hw_E9gviuAGYedwRR6zzVFZQtHLOcpFP10Dg4AUKsOE@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11863,6 +11863,9 @@ with pkgs;
>  
>    openlilylib-fonts = recurseIntoAttrs (callPackage ../misc/lilypond/fonts.nix { });
>  
> +  mongoc_1 = mongoc;
> +  mongoc_2 = callPackage ../by-name/mo/mongoc/package.nix { version = "2.3.0"; };

Please move the 2.3.0 version into a 2.nix file next to package.nix. Updating the version in all-packages.nix is not nice.
