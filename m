From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:39:42 +0000
Message-ID: <513364.rc3408644680@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408644680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613213942.rJpArCcaTkmF_phQZ1FWoctVKEXfgFOntColpNUu5Q0@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace configure --replace-fail 'ac_cv_sizeof_void_p=0' \
> +      'ac_cv_sizeof_void_p=${
> +        builtins.toString (
> +          if stdenv.hostPlatform.is32bit then
> +            4
> +          else if stdenv.hostPlatform.is64bit then
> +            8

```suggestion
            "4"
          else if stdenv.hostPlatform.is64bit then
            "8"
```
