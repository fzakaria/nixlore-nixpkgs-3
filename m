From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Sat, 18 May 2019 23:39:27 +0000
Message-ID: <61681.rc285359370@nixpkgs.nixlore.dev>
In-Reply-To: <61681.patch.1bcd9b1ddca9@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev> <61681.patch.1bcd9b1ddca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#discussion_r285359370
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
> @@ -189,15 +194,11 @@ in {
>      };
>  
>      vSync = mkOption {
> -      type = types.enum [

To maintain backwards compatibility I'd suggest having

    with types; either bool (enum [ "none" … "opengl-mswc" ])

instead and then adding something like
```
apply = x:
  let
    res = x != "none";
    msg =
      "The type of services.compton.vSync has changed to bool:"
      + " interpreting ${x} as ${res}";
  in
    if isBool x then x
    else warn msg res;
```
