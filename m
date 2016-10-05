From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 4.7 -> 5.4
Date: Wed, 05 Oct 2016 07:39:49 +0000
Message-ID: <19233.rc81915278@nixpkgs.nixlore.dev>
In-Reply-To: <19233.rc81839940@nixpkgs.nixlore.dev>
References: <19233@nixpkgs.nixlore.dev> <19233.rc81839940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19233#discussion_r81915278
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11893,14 +11893,19 @@ in
> [...]
>  
>    ardour3 =  callPackage ../applications/audio/ardour/ardour3.nix {
>      inherit (gnome2) libgnomecanvas libgnomecanvasmm;
>      inherit (vamp) vampSDK;
>    };
>  
> -  ardour4 =  callPackage ../applications/audio/ardour {
> +  ardour4 =  callPackage ../applications/audio/ardour/ardour4.nix {

I left it in because it seems like there are still some midi related bugs in the new release. 
Also with each new release the binary name gets a suffix with the major version number
(e.g. for 4.7 its `ardour4`, and for 5.4 now `ardour5`. So it seems like it would make sense that
both versions are available, which is also like  [they are handled for fedora](https://admin.fedoraproject.org/pkgdb/packages/ardour%2A/)
