From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11docker: init at 5.4.1
Date: Fri, 15 Feb 2019 17:51:48 +0000
Message-ID: <55723.rc257331648@nixpkgs.nixlore.dev>
In-Reply-To: <55723.rc257327979@nixpkgs.nixlore.dev>
References: <55723@nixpkgs.nixlore.dev> <55723.rc257327979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55723#discussion_r257331648
X-GitHub-Login: jD91mZM2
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

Shouldn't be - this is just a more recent version. Good idea! How does one throw in a deprecation warning?
