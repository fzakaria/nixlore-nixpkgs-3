From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 19:47:08 +0000
Message-ID: <82429.rc391852702@nixpkgs.nixlore.dev>
In-Reply-To: <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.patch.4cf30b1a05a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391852702
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -257,12 +270,12 @@ in {
>    ###### implementation
>  
>    config = mkIf cfg.enable {
> -    systemd.services.mediatomb = {
> -      description = "MediaTomb media Server";
> +    systemd.services."${name}"= {

Given the module is called `mediatomb` this might cause some confusion. It might make more sense to continue to call the `systemd` service `mediatomb` and then add a `gerbera` alias.
