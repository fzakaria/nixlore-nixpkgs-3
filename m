From: "mveytsman" <mveytsman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sat, 16 May 2020 20:36:43 +0000
Message-ID: <87928.rc426189014@nixpkgs.nixlore.dev>
In-Reply-To: <87928.rc426179853@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.rc426179853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r426189014
X-GitHub-Login: mveytsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "htmlbeautifier";
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;
> +  exes = [ "htmlbeautifier" ];
> +
> +  # toString prevents the update script from being copied into the nix store
> +  passthru.updateScript = toString ./update;

I found similar ones in [cocoapods](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/cocoapods/update) but I see some that don't have it, e.g [ruby-zoom](https://github.com/NixOS/nixpkgs/tree/master/pkgs/tools/text/ruby-zoom) and [solargraph](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/ruby-modules/solargraph).

Do you think I should remove it?
