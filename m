From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] next: Fix #74258
Date: Tue, 26 Nov 2019 15:45:58 +0000
Message-ID: <74265.rc350820987@nixpkgs.nixlore.dev>
In-Reply-To: <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
References: <74265@nixpkgs.nixlore.dev> <74265.patch.417d6354c8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74265#discussion_r350820987
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/next/default.nix b/pkgs/applications/networking/browsers/next/default.nix
> @@ -1,86 +1,90 @@
> [...]
> -      homepage = https://next.atlas.engineer;
> -      license = licenses.bsd3;
> -      maintainers = [ maintainers.lewo ];
> -      platforms = [ "x86_64-linux" ];
> -    };
> -  }
> +  meta = with stdenv.lib; {
> +    description = "Infinitely extensible web-browser (with Lisp development files using webkitgtk platform port)";

```suggestion
    description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
```
