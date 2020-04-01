From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 21:26:16 +0000
Message-ID: <83904.rc401919538@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc401829611@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc401829611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401919538
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -176,11 +161,6 @@ in {
>      # Implementation
>  
>      config = mkIf cfg.enable {
> -      services.sanoid.settings = mkMerge [
> -        (mapAttrs' (d: v: nameValuePair ("template_" + d) v.settings) cfg.templates)

Oh, I'm discovering this new ˋsettingsˋ scheme. So indeed it's unusual but it's not using it that will soon be confusing.
