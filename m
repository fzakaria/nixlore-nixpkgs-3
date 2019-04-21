From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nzbget: Fix script for copying default config file template
Date: Sun, 21 Apr 2019 12:12:07 +0000
Message-ID: <51235.rc277165497@nixpkgs.nixlore.dev>
In-Reply-To: <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
References: <51235@nixpkgs.nixlore.dev> <51235.patch.36c5b2bccf30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51235#discussion_r277165497
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -4,6 +4,7 @@ with lib;
>  
>  let
>    cfg = config.services.nzbget;
> +  dataDir = builtins.dirOf cfg.configFile;

Now the `dataDir` option is no longer being used, but remains in the module. If the option is really to be removed you should use `mkRemovedOptionModule` and possibly mention in release notes.
