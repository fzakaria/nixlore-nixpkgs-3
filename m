From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Sun, 05 Aug 2018 14:15:12 +0000
Message-ID: <43852.rc207738093@nixpkgs.nixlore.dev>
In-Reply-To: <43852.patch.cc27c00e8254@nixpkgs.nixlore.dev>
References: <43852@nixpkgs.nixlore.dev> <43852.patch.cc27c00e8254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852#discussion_r207738093
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/durations.nix b/lib/durations.nix
> @@ -0,0 +1,245 @@
> [...]
> +  #    18000000000
> +  #
> +  #    nix-repl> with lib.durations; toUsec (parseWithIntFallback "s" 5)
> +  #    5000000
> +  #
> +  #    nix-repl> with lib.durations; parseWithIntFallback "y" "foo"
> +  #    { error = "Invalid duration \"foo\": Expected natural number but got \"\"."; }
> +  parseWithIntFallback = fallbackUnit: value:

I'm also planning to add a corresponding `durationWithIntFallback` type.
