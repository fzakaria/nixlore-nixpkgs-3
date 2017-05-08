From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activator: remove package from package-set
Date: Mon, 08 May 2017 16:57:25 +0000
Message-ID: <25616.rc115297811@nixpkgs.nixlore.dev>
In-Reply-To: <25616.patch.25a3563102e2@nixpkgs.nixlore.dev>
References: <25616@nixpkgs.nixlore.dev> <25616.patch.25a3563102e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25616#discussion_r115297811
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6320,8 +6320,6 @@ with pkgs;
>  
>    ### DEVELOPMENT / TOOLS
>  
> -  activator = callPackage ../development/tools/activator { };

I'm not sure if we have a general policy on this, but I generally appreciate it when instead of removing derivation attributes, we replace them with something like `throw "Typesafe Activator was removed in X for reason Y. See https://github.com/NixOS/nixpkgs/pull/25616 for more information"`, and then eventually we delete the attribute. This gives people a way to figure out what went wrong (although `nix-env` will just break silently, but fixing that is more work) even if they can't get the package.

I think there are probably better ways to do this in a more systematic way, but until we've agreed on those, I'd prefer a `throw`
