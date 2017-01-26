From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:28:46 +0000
Message-ID: <16654.rc97975632@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.c5f1f9a3b5bc@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.c5f1f9a3b5bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97975632
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kbdlight.nix b/nixos/modules/programs/kbdlight.nix
> @@ -11,6 +11,13 @@ in
> [...]
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ pkgs.kbdlight ];
> -    security.setuidPrograms = [ "kbdlight" ];
> +
> +    security.permissionsWrappers.setuid =
> +    [ { program = "kbdlight";
> +        source  = "${pkgs.kbdlight.out}/bin/kbdlight";
> +        owner   = "root";

this program, source, owner, etc, pattern repeats so often that I'm wondering whether we can hide it in a function with sensible defaults .. any ideas?
