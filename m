From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Tue, 11 Oct 2016 23:06:09 +0000
Message-ID: <19457.rc82907974@nixpkgs.nixlore.dev>
In-Reply-To: <19457.rc82890284@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.rc82890284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r82907974
X-GitHub-Login: dipinhora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,54 +1,85 @@
> [...]
>    # Disable problematic networking tests
>    patches = [ ./disable-tests.patch ];
>  
>    preBuild = ''
>      # Fix tests
>      substituteInPlace packages/process/_test.pony \
> -        --replace "/bin/cat" "${coreutils}/bin/cat"
> +        --replace "/bin" "${coreutils}/bin"

Forgot to mention, the source of the file being patched is at: https://github.com/ponylang/ponyc/blob/master/packages/process/_test.pony with references to `/bin` on lines 27, 32, 55, 62, 82, 88, 184, 190, 211, 216, 244 and 249.
