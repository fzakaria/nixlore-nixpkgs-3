From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 17:39:44 +0000
Message-ID: <55723.rc257327979@nixpkgs.nixlore.dev>
In-Reply-To: <55723.patch.346df14000fa@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev> <55723.patch.346df14000fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#discussion_r257327979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4517,7 +4519,11 @@ in
>  
>    nylon = callPackage ../tools/networking/nylon { };
>  
> -  nxproxy = callPackage ../tools/admin/nxproxy { };
> +  nxproxy = throw ''

are there any major differences between this `nxproxy` and the `nxproxy` from `nx-libs`? Unless I'd add an alias to `pkgs/top-level/aliases.nix` and probably throw a deprecation warning.
