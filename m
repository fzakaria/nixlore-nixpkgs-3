From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: security.pam: Rename enableU2F and add opts
Date: Tue, 03 Jul 2018 15:00:32 +0000
Message-ID: <40455.rc199840409@nixpkgs.nixlore.dev>
In-Reply-To: <40455.rc199836779@nixpkgs.nixlore.dev>
References: <40455@nixpkgs.nixlore.dev> <40455.rc199836779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40455#discussion_r199840409
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -250,6 +250,9 @@ with lib;
>      (mkRenamedOptionModule [ "programs" "info" "enable" ] [ "documentation" "info" "enable" ])
>      (mkRenamedOptionModule [ "programs" "man"  "enable" ] [ "documentation" "man"  "enable" ])
>  
> +    # PAM
> +    (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])
> +

That's defined on every (freeform) service. I don't believe the rename module supports a usecase where something like `security.pam.services.<name?>.u2fAuth` is renamed.
