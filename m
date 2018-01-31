From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Wed, 31 Jan 2018 10:58:46 +0000
Message-ID: <34351.rc165018197@nixpkgs.nixlore.dev>
In-Reply-To: <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.patch.f620b1b693ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r165018197
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -151,7 +171,7 @@ let
>          unlink $out/lib/modules/${modDirVersion}/source
>  
>          mkdir -p $dev/lib/modules/${modDirVersion}/build
> -        cp -dpR ../$sourceRoot $dev/lib/modules/${modDirVersion}/source
> +        cp -dpR .. $dev/lib/modules/${modDirVersion}/source

Hmm. Does this now copy way too much to `$dev/lib/modules/${modDirVersion}/source`?
