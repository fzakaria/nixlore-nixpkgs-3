From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pxview: init at 0.2.5
Date: Sat, 18 Apr 2020 04:06:40 +0000
Message-ID: <78352.rc410604034@nixpkgs.nixlore.dev>
In-Reply-To: <78352.patch.9356945f912d@nixpkgs.nixlore.dev>
References: <78352@nixpkgs.nixlore.dev> <78352.patch.9356945f912d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78352#discussion_r410604034
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pxview/default.nix b/pkgs/development/tools/pxview/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # https://sourceforge.net/p/pxlib/bugs/12/
> +  NIX_LDFLAGS = "-lm";
> +  NIX_CFLAGS_COMPILE = "-Wno-format-security";
> +
> +  meta = with stdenv.lib; {
> +    description = "Program to convert Paradox databases";
> +    homepage = http://pxlib.sourceforge.net/pxview/;

```suggestion
    homepage = "http://pxlib.sourceforge.net/pxview/";
```
