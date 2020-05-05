From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duosec: fix module [20.03]
Date: Tue, 05 May 2020 23:18:54 +0000
Message-ID: <87006.rc420463718@nixpkgs.nixlore.dev>
In-Reply-To: <87006.patch.55f53dd232ac@nixpkgs.nixlore.dev>
References: <87006@nixpkgs.nixlore.dev> <87006.patch.55f53dd232ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87006#discussion_r420463718
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/duosec.nix b/nixos/modules/security/duosec.nix
> @@ -24,22 +24,6 @@ let
> [...]
> -    "duo/login_duo.conf" =
> -      { source = pkgs.writeText "login_duo.conf" configFileLogin;
> -        mode   = "0600";
> -        user   = "sshd";
> -      };
> -  };
> -
> -  pamCfgFile = optional cfg.pam.enable {

Uhm, `loginCfgFile` is an attrset but the `optional` here is producing a list. It shouldn't be an error yet: `loaOf` is deprecated but it should just raise a warning, not sure what's going on here.
In any case this is the proper fix for the future removal of `loaOf`.
