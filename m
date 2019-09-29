From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: don't use sudo.extraRules for wheel rule
Date: Sun, 29 Sep 2019 09:22:38 +0000
Message-ID: <58396.rc329345673@nixpkgs.nixlore.dev>
In-Reply-To: <58396.rc274961594@nixpkgs.nixlore.dev>
References: <58396@nixpkgs.nixlore.dev> <58396.rc274961594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58396#discussion_r329345673
X-GitHub-Login: jluttine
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

I guess it should be `mkBefore [ ... ]`, that is, `mkBefore` for the whole list. At least when I played around with these a bit, I needed to use it like that - thanks to an advise at IRC from @jD91mZM2.
