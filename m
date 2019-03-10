From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fixes build with rust 1.33
Date: Sun, 10 Mar 2019 17:43:45 +0000
Message-ID: <57175.rc264049970@nixpkgs.nixlore.dev>
In-Reply-To: <57175.rc264047156@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev> <57175.rc264047156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175#discussion_r264049970
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -92,6 +92,15 @@ let
>  
>    browserPatches = [
>      ./env_var_for_system_dir.patch
> +    (fetchpatch {

https://github.com/NixOS/nixpkgs/blob/cff3ab79b5af82f404392a8eb4fc501ffddf61cc/pkgs/applications/networking/browsers/firefox/packages.nix#L19-L21

and

https://github.com/NixOS/nixpkgs/blob/cff3ab79b5af82f404392a8eb4fc501ffddf61cc/pkgs/applications/networking/browsers/firefox/packages.nix#L51-L55

are two examples how we do patches per flavor.
