From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scc: init at 2.8.0
Date: Wed, 09 Oct 2019 16:30:44 +0000
Message-ID: <70830.rc333113343@nixpkgs.nixlore.dev>
In-Reply-To: <70830.patch.c7643dba2512@nixpkgs.nixlore.dev>
References: <70830@nixpkgs.nixlore.dev> <70830.patch.c7643dba2512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70830#discussion_r333113343
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/scc/default.nix b/pkgs/development/tools/misc/scc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  goPackagePath = "github.com/boyter/scc";
> +
> +  meta = {
> +    homepage = https://github.com/boyter/scc;
> +    description = "A very fast accurate code counter with complexity calculations and COCOMO estimates written in pure Go";
> +    maintainers = with stdenv.lib.maintainers; [ sigma ];
> +    license = with stdenv.lib.licenses; [ unlicense /* or */ mit ];
> +    platforms = stdenv.lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
