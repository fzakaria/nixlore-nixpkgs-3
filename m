From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ping: init 0.6.0
Date: Wed, 27 Feb 2019 17:04:08 +0000
Message-ID: <56428.rc260848858@nixpkgs.nixlore.dev>
In-Reply-To: <56428.rc260582277@nixpkgs.nixlore.dev>
References: <56428@nixpkgs.nixlore.dev> <56428.rc260582277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56428#discussion_r260848858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9016,6 +9016,8 @@ in
>  
>    phantomjs2 = libsForQt5.callPackage ../development/tools/phantomjs2 { };
>  
> +  ping = callPackages ../development/web/ping { };

Manual says that for things under `development` should be
> it’s used to support software development

And then goes on to mention libraries, compilers, and build-managers.
None on which will ever become a gui application.

You could say that an application like this would support software development, but so could an IDE, and they never should go under `development`.

I'd say that things like `postman` should be moved to a new place under `applications/` and the closest thing we have currently is something like `applications/networking`.
