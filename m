From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Sat, 18 Nov 2017 03:57:23 +0000
Message-ID: <31763.rc151827705@nixpkgs.nixlore.dev>
In-Reply-To: <31763.patch.2a8bd9e2a11a@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev> <31763.patch.2a8bd9e2a11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#discussion_r151827705
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -54,8 +54,6 @@ let
>      ));
>    in listToAttrs (map mkAuthKeyFile usersWithKeys);
>  
> -  supportOldHostKeys = !versionAtLeast config.system.stateVersion "15.07";

In the release notes, after fixing their host keys, they can safely change their state version from anything prior to `17.03`, to `17.03`, as vetted here: https://search.nix.gsc.io/?q=stateVersion
