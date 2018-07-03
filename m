From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: security.pam: Rename enableU2F and add opts
Date: Tue, 03 Jul 2018 14:51:34 +0000
Message-ID: <40455.rc199836779@nixpkgs.nixlore.dev>
In-Reply-To: <40455.patch.f0bfd2badd88@nixpkgs.nixlore.dev>
References: <40455@nixpkgs.nixlore.dev> <40455.patch.f0bfd2badd88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40455#discussion_r199836779
X-GitHub-Login: infinisil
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

Isn't this missing the u2fAuth -> u2f.enable change?
