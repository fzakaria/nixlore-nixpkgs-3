From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: fix sanoid.conf generation
Date: Wed, 01 Apr 2020 21:18:08 +0000
Message-ID: <83904.rc401915294@nixpkgs.nixlore.dev>
In-Reply-To: <83904.rc401829611@nixpkgs.nixlore.dev>
References: <83904@nixpkgs.nixlore.dev> <83904.rc401829611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83904#discussion_r401915294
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

So, while fixing the bug I was looking to strip unecessary complexity like using ˋmkMergeˋ and then when submiting this PR I thought that having a module changing its own user-faced option is unusual and confusing, and so far I don't see the added value when one can just merge everything in the call to ˋgenerators.toINIˋ. Sounds right for you?
