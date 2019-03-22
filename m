From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocomp: init at 2019-03-12
Date: Fri, 22 Mar 2019 14:48:35 +0000
Message-ID: <58037.rc268201524@nixpkgs.nixlore.dev>
In-Reply-To: <58037.rc267976033@nixpkgs.nixlore.dev>
References: <58037@nixpkgs.nixlore.dev> <58037.rc267976033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58037#discussion_r268201524
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18568,6 +18568,8 @@ in
>  
>    natron = callPackage ../applications/video/natron { };
>  
> +  NeoComp = callPackage ../applications/window-managers/NeoComp { };

That made it segfault for you?  Ha!

I didn't do this because it checks for `XDG_CONFIG_DIRS`, which seemed like a better way to give it these paths rather than patching.

I'm still a bit confused about §13.2.  Some parts of it seem to be in conflict, e.g. ‘try to stick to the upstream package name’ and ‘don't use uppercase letters in the `name` attribute’.  I've restructured the name/version after re-reading that section, though.
