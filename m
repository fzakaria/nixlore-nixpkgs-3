From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission: refactor preStart into script; add test
Date: Mon, 19 Mar 2018 05:53:56 +0000
Message-ID: <37329.rc175336448@nixpkgs.nixlore.dev>
In-Reply-To: <37329.rc175295477@nixpkgs.nixlore.dev>
References: <37329@nixpkgs.nixlore.dev> <37329.rc175295477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37329#discussion_r175336448
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -21,6 +21,16 @@ let
>  
>    # for users in group "transmission" to have access to torrents
>    fullSettings = { umask = 2; download-dir = downloadDir; incomplete-dir = incompleteDir; } // cfg.settings;
> +
> +  preStart = pkgs.writeScript "transmission-pre-start" ''
> +    #!${pkgs.runtimeShell}
> +    set -ex
> +    for DIR in ${homeDir} ${settingsDir} ${fullSettings.download-dir} ${fullSettings.incomplete-dir}; do

Good idea! Though I think I did one better (and easier actually): represent the list in nix. Reflect to shell.

Also added a test for even extra future proofing haha.
