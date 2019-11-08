From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users:added users.allowLoginless option
Date: Fri, 08 Nov 2019 23:57:06 +0000
Message-ID: <73082.rc344410299@nixpkgs.nixlore.dev>
In-Reply-To: <73082.patch.2bc74dc7b049@nixpkgs.nixlore.dev>
References: <73082@nixpkgs.nixlore.dev> <73082.patch.2bc74dc7b049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73082#discussion_r344410299
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -72,6 +72,7 @@ with lib;
>      (mkRemovedOptionModule [ "security" "setuidPrograms" ] "Use security.wrappers instead")
>  
>      (mkRenamedOptionModule [ "security" "virtualization" "flushL1DataCache" ] [ "security" "virtualisation" "flushL1DataCache" ])
> +    (mkRenamedOptionModule ["security" "initialRootPassword"] ["users" "users" "root" "initialHashedPassword"])

please add this to `nixos/modules/config/users-groups.nix` instead, like done in other places - we intend to move away from a global `rename.nix`.
