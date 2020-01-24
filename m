From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfizz: init at unstable-2020-01-19
Date: Fri, 24 Jan 2020 09:53:01 +0000
Message-ID: <78039.rc370549834@nixpkgs.nixlore.dev>
In-Reply-To: <78039.patch.49085db022db@nixpkgs.nixlore.dev>
References: <78039@nixpkgs.nixlore.dev> <78039.patch.49085db022db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78039#discussion_r370549834
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sfizz/default.nix b/pkgs/applications/audio/sfizz/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/sfztools/sfizz";
> +    description = "SFZ jack client and LV2 plugin";
> +    license = licenses.bsd2;
> +    maintainers = [ maintainers.magnetophon ];
> +    platforms = platforms.all;

looks like clang doesn't like this
```suggestion
    badPlatforms = platforms.darwin;
```
or
```
  broken = stdenv.cc.isClang;
```
