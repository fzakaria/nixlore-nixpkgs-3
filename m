From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Wed, 22 Apr 2020 20:17:02 +0000
Message-ID: <84117.rc413298551@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#discussion_r413298551
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu-mainline/default.nix b/pkgs/misc/emulators/yuzu-mainline/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Trick the configure system
> +  preConfigure = ''
> +    sed -n 's,^ *path = \(.*\),\1,p' .gitmodules | while read path; do
> +      mkdir "$path/.git"
> +    done
> +  '';
> +
> +  enableParallelBuilding = true;

I believe you don't need to specify `enableParallelBuilding` in this instance, from the nixpkgs manual:

> Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true. 

So you don't need to specify this flag at all in your packages, unless to disable it. It's already on by default when it ought to be, and can be disabled when it causes problems.
