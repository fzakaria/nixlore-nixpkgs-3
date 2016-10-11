From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Tue, 11 Oct 2016 22:42:35 +0000
Message-ID: <19457.rc82904837@nixpkgs.nixlore.dev>
In-Reply-To: <19457.rc82890284@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.rc82890284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r82904837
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

Adding `coreutils` to `PATH` or `buildInputs` doesn't help because `_test.pony` explicitly look for `/bin/echo` and `/bin/cat`.

I've updated the search string for the `substituteInPlace` to be rooted so that it will only match a `/bin` at the beginning of a path and not in the middle of the path.

Let me know if this still is too brittle or if you guys have any suggestions on how to handle this in a not so brittle manner.
