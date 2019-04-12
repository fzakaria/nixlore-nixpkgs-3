From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Fri, 12 Apr 2019 15:39:32 +0000
Message-ID: <58396.rc274961594@nixpkgs.nixlore.dev>
In-Reply-To: <58396.patch.687062445ee3@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev> <58396.patch.687062445ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396#discussion_r274961594
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -171,12 +171,6 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    security.sudo.extraRules = [
> -      { groups = [ "wheel" ];

I think a `[ (mkBefore { groups = ... }) ]` might work
