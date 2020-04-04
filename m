From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] junicode: update to 1.002 and correct license
Date: Sat, 04 Apr 2020 13:37:10 +0000
Message-ID: <82044.rc403470999@nixpkgs.nixlore.dev>
In-Reply-To: <82044.rc403469939@nixpkgs.nixlore.dev>
References: <82044@nixpkgs.nixlore.dev> <82044.rc403469939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82044#discussion_r403470999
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

I just realized that this is using `fetchzip`, not `mkDerivation`. I'm not sure if the "name from pname and version" behaviour is implemented here. If it isn't, you additionally need to set

```
name = "${pname}-${version}";
```
