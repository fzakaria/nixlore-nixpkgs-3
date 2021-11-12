From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vbam: add wxWidgets GUI
Date: Fri, 12 Nov 2021 16:50:18 +0000
Message-ID: <76617.rc748438781@nixpkgs.nixlore.dev>
In-Reply-To: <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
References: <76617@nixpkgs.nixlore.dev> <76617.patch.ec36525c4ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76617#discussion_r748438781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/vbam/default.nix b/pkgs/misc/emulators/vbam/default.nix
> @@ -35,23 +41,25 @@ stdenv.mkDerivation rec {
> [...]
> -  meta =  with stdenv.lib; {
> +  meta =  with lib; {
>      description = "A merge of the original Visual Boy Advance forks";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ lassulus ];
>      homepage = http://vba-m.com/;
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```
