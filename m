From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwm-status: 1.5.0 -> 1.6.0
Date: Thu, 27 Dec 2018 17:49:22 +0000
Message-ID: <52982.rc244197629@nixpkgs.nixlore.dev>
In-Reply-To: <52982.patch.6621b92ad145@nixpkgs.nixlore.dev>
References: <52982@nixpkgs.nixlore.dev> <52982.patch.6621b92ad145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52982#discussion_r244197629
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwm/dwm-status.nix b/pkgs/applications/window-managers/dwm/dwm-status.nix
> @@ -1,31 +1,42 @@
> [...]
> +, enableAlsaUtils ? true, alsaUtils, coreutils
> +, enableNetwork ? true, dnsutils, iproute, wirelesstools }:
>  
>  let
> -  binPath = stdenv.lib.makeBinPath [
> -    alsaUtils bash coreutils
> -  ];
> +  bins =

```suggestion
   bins = lib.optionals enableAlsaUtils [
     alsaUtils
     coreutils
   ] ++ (lib.optionals enableNetwork [
     dnsutils
     iproute
     wirelesstools
   ]);
```

(not sure if the parenthesis are necessary)
