From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Thu, 17 Dec 2026 23:51:43 +0000
Message-ID: <600960.rc4970903260@nixpkgs.nixlore.dev>
In-Reply-To: <600960.rc4970257116@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev> <600960.rc4970257116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#discussion_r4970903260
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
> @@ -147,8 +147,8 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    assertions = (
> -      map
> +    assertions =
> +      (concatMap

Ah, that's what I get for trying to be clever. Fixed
