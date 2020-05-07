From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Thu, 07 May 2020 11:33:17 +0000
Message-ID: <87016.rc421435368@nixpkgs.nixlore.dev>
In-Reply-To: <87016.patch.90bc3ec9b97e@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev> <87016.patch.90bc3ec9b97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#discussion_r421435368
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -42,11 +42,6 @@ in {
>    };
>    config = mkMerge [
>      (mkIf cfg.enable {
> -      assertions = singleton {

This is probably not the right move here. We are removing the option because somewhere else we have a `foo -> nscd.enabled` condition. if `foo` isn't the falsey value you could still enable `sssd` while `nscd` would be allowed to be disabled. Is that really desired?
