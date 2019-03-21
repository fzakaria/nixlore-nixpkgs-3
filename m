From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocomp: init at 2019-03-12
Date: Thu, 21 Mar 2019 22:09:07 +0000
Message-ID: <58037.rc267976033@nixpkgs.nixlore.dev>
In-Reply-To: <58037.patch.a86f06240d64@nixpkgs.nixlore.dev>
References: <58037@nixpkgs.nixlore.dev> <58037.patch.a86f06240d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58037#discussion_r267976033
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18568,6 +18568,8 @@ in
>  
>    natron = callPackage ../applications/video/natron { };
>  
> +  NeoComp = callPackage ../applications/window-managers/NeoComp { };

please make the attribute lowercase (`neocomp`), per: https://nixos.org/nixpkgs/manual/#sec-package-naming .

Actually I just pushed a commit fixing this but more importantly helping neocomp find its assets so it doesn't segfault on launch! :)
