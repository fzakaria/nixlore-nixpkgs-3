From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zanshin: 2019-07-28 -> 0.5.71
Date: Tue, 28 Jan 2020 14:02:48 +0000
Message-ID: <78155.rc371818932@nixpkgs.nixlore.dev>
In-Reply-To: <78155.patch.ed68721cdea9@nixpkgs.nixlore.dev>
References: <78155@nixpkgs.nixlore.dev> <78155.patch.ed68721cdea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78155#discussion_r371818932
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zanshin/default.nix b/pkgs/applications/office/zanshin/default.nix
> @@ -1,21 +1,19 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "KDE";
> -    repo = "zanshin";
> -    rev = "a8c223e745ed7e6aa3dd3cb0786a625a5c54e378";
> -    sha256 = "0jglwh30x7qrl41n3dhawn4c25dmrzscpvcajhgb6fwcl4w8cgfm";
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";

It would be nice to use the kde fetchurl mirror so that we aren't relying solely upon download.kde.org for mirror resolution.
```suggestion
    url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
```
