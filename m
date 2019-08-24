From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ljsyscall: init at 20180515
Date: Sat, 24 Aug 2019 12:21:45 +0000
Message-ID: <67385.rc317356139@nixpkgs.nixlore.dev>
In-Reply-To: <67385.patch.53469122b517@nixpkgs.nixlore.dev>
References: <67385@nixpkgs.nixlore.dev> <67385.patch.53469122b517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67385#discussion_r317356139
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -80,6 +80,18 @@ with super;
>      */
>    });
>  
> +  ljsyscall = super.ljsyscall.override(rec {
> +    version = "20180515";
> +    # package hasn't seen any release for a long time
> +    src = pkgs.fetchFromGitHub {
> +      owner = "justincormack"; repo = "ljsyscall";

Or these on separate lines
