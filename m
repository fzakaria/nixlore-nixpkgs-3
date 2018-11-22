From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 16:11:54 +0000
Message-ID: <50873.rc235775931@nixpkgs.nixlore.dev>
In-Reply-To: <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235775931
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -1,36 +1,40 @@
> [...]
> +    sha256 = "0icwgcgldildb3blib850f7kll1knyxdylk2ic33rcddr60rxib2";
>    };
> -  
> +
>    DESTDIR = "$(out)";
> -  
> +
>    NIX_LDFLAGS = "-lkmod";

```suggestion
  NIX_LDFLAGS = "-lkmod -lsystemd";
```
solves the problem.
