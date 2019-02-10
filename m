From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-beta: 1.0-beta.2 -> 1.0-rc1
Date: Sun, 10 Feb 2019 11:52:47 +0000
Message-ID: <55117.rc255334290@nixpkgs.nixlore.dev>
In-Reply-To: <55117.rc253297960@nixpkgs.nixlore.dev>
References: <55117@nixpkgs.nixlore.dev> <55117.rc253297960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55117#discussion_r255334290
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -60,10 +60,11 @@ in {
>      extraPackages = mkOption {
>        type = with types; listOf package;
>        default = with pkgs; [
> +        swaylock swayidle

I this is the only correct way to do it, as they are independent executables that do not depend on each other (since sway v1.0).
