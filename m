From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] junicode: update to 1.002 and correct license
Date: Sat, 04 Apr 2020 13:28:27 +0000
Message-ID: <82044.rc403470163@nixpkgs.nixlore.dev>
In-Reply-To: <82044.patch.9c7dc00719c9@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev> <82044.patch.9c7dc00719c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044#discussion_r403470163
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/junicode/default.nix b/pkgs/data/fonts/junicode/default.nix
> @@ -1,20 +1,21 @@
>  { lib, fetchzip }:
>  
>  fetchzip {
> -  name = "junicode-0.7.8";
> +  name = "junicode-1.002";
>  
> -  url = mirror://sourceforge/junicode/junicode/junicode-0-7-8/junicode-0-7-8.zip;
> +  url = mirror://sourceforge/junicode/junicode/junicode-1.002/junicode-1.002.zip;

To enable automatic updates and make this less error-prone, this should make use of the `version`:

```suggestion
  url = mirror://sourceforge/junicode/junicode/junicode-${version}/junicode-${version}.zip;
```
