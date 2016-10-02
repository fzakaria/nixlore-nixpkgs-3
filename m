From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deluge module: support specifying number of open files
Date: Sun, 02 Oct 2016 21:46:10 +0000
Message-ID: <18351.rc81478720@nixpkgs.nixlore.dev>
In-Reply-To: <18351.patch.d7712a95d34a@nixpkgs.nixlore.dev>
References: <18351@nixpkgs.nixlore.dev> <18351.patch.d7712a95d34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18351#discussion_r81478720
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -5,16 +5,19 @@ with lib;
> [...]
>    options = {
>      services.deluge = {
> -      enable = mkOption {
> -        default = false;
> -        example = true;
> +      enable = mkEnableOption "Start deluge daemon";
> +
> +      openFiles = mkOption {

I think `maxOpenFiles` or `openFilesLimit` would be more clear naming or this variable.
