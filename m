From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/nsswitch cleanup nss modules
Date: Mon, 11 May 2020 14:15:46 +0000
Message-ID: <87016.rc423071331@nixpkgs.nixlore.dev>
In-Reply-To: <87016.rc421435368@nixpkgs.nixlore.dev>
References: <87016@nixpkgs.nixlore.dev> <87016.rc421435368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87016#discussion_r423071331
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -42,11 +42,6 @@ in {
>    };
>    config = mkMerge [
>      (mkIf cfg.enable {
> -      assertions = singleton {

I further improved the error message in `nsswitch.nix`, to also show the generated path of nssModules, so this should be covered.
