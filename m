From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quoting "$vars" in xsession
Date: Tue, 25 Apr 2017 18:07:02 +0000
Message-ID: <25199.rc113269084@nixpkgs.nixlore.dev>
In-Reply-To: <25199.patch.0ad2ba698f12@nixpkgs.nixlore.dev>
References: <25199@nixpkgs.nixlore.dev> <25199.patch.0ad2ba698f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25199#discussion_r113269084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -33,7 +33,7 @@ let
>        #! ${pkgs.bash}/bin/bash
>  
>        # Handle being called by SDDM.
> -      if test "''${1:0:1}" = / ; then eval exec $1 $2 ; fi
> +      if test "''${1:0:1}" = / ; then eval exec "$1" "$2" ; fi

~~this one also handles multiple arguments (more then three) correctly:~~

```
if test "''${1:0:1}" = / ; then
  shift;
  eval exec "$@";
fi
```

it did not work.
