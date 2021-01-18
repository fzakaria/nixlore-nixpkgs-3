From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Mon, 18 Jan 2021 18:46:10 +0000
Message-ID: <85790.rc559746440@nixpkgs.nixlore.dev>
In-Reply-To: <85790.patch.d26c1f3509d6@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev> <85790.patch.d26c1f3509d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790#discussion_r559746440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
> @@ -1,31 +1,28 @@
> [...]
>      install -Dm0444 -t $out/ memtest.bin
>    '';
>  
> -  meta = {
> -    homepage = "http://www.memtest.org/";
> -    description = "A tool to detect memory errors";
> -    license = stdenv.lib.licenses.gpl2;
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
