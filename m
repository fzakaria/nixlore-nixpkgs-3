From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Mon, 11 Nov 2019 19:51:31 +0000
Message-ID: <73237.rc344881499@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc344843799@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc344843799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r344881499
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,167 @@ let
>                    , testCloneConfig
>                    }:
>      let
> +
> +      # FIXME taken from tests/boot.nix - should probably be moved to a common location
> +      pythonDict = params: "\n    {\n        ${concatStringsSep ",\n        " (mapAttrsToList (name: param: "\"${name}\": \"${param}\"") params)},\n    }\n";

@FRidh just pushed a change. what do you think?

doesn't the change proposed #73241 run into the same issue with the linter ?
