From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Thu, 06 Jun 2019 23:39:09 +0000
Message-ID: <62113.rc291410693@nixpkgs.nixlore.dev>
In-Reply-To: <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.patch.c1a9f92726b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r291410693
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +      debug = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Log more things that aren't directly related to booting a recognized client";
> +      };
> +
> +      logTimestamps = mkOption {

If this is logging to syslog then won't time stamps always be added anyways? If this is true will there be 2 timestamps for every entry?
