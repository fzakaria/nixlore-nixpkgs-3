From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] compton: 0.1_beta2.5 -> 6.2
Date: Sun, 19 May 2019 21:23:05 +0000
Message-ID: <61681.rc285398250@nixpkgs.nixlore.dev>
In-Reply-To: <61681.rc285359370@nixpkgs.nixlore.dev>
References: <61681@nixpkgs.nixlore.dev> <61681.rc285359370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61681#discussion_r285398250
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/compton.nix b/nixos/modules/services/x11/compton.nix
> @@ -189,15 +194,11 @@ in {
>      };
>  
>      vSync = mkOption {
> -      type = types.enum [

Nice! But I was thinking of using the actual [`apply` function](https://github.com/NixOS/nixpkgs/blob/6d3b7390bc683eea884f9e1d5846632e4fe10428/lib/options.nix#L43-L44) of the `mkOption` argument.

See, for example, in `system-environment.nix`: https://github.com/NixOS/nixpkgs/blob/6d3b7390bc683eea884f9e1d5846632e4fe10428/nixos/modules/config/system-environment.nix#L17-L28
