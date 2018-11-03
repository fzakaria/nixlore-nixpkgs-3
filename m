From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] gitlab fixes
Date: Sat, 03 Nov 2018 13:38:03 +0000
Message-ID: <49682.rc230555360@nixpkgs.nixlore.dev>
In-Reply-To: <49682.rc230554647@nixpkgs.nixlore.dev>
References: <49682@nixpkgs.nixlore.dev> <49682.rc230554647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49682#discussion_r230555360
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -305,7 +296,6 @@ in {
>  
>        initialRootPassword = mkOption {
>          type = types.str;
> -        default = "UseNixOS!";

Right, this would mean people would now then have to configure a (unused) `initialRootPassword` for deployments already active since a long time, which is silly. Updated.
