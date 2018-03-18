From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] transmission: refactor preStart into script; add test
Date: Sun, 18 Mar 2018 16:41:11 +0000
Message-ID: <37329.rc175295113@nixpkgs.nixlore.dev>
In-Reply-To: <37329.patch.aa16dc9b0c7a@nixpkgs.nixlore.dev>
References: <37329@nixpkgs.nixlore.dev> <37329.patch.aa16dc9b0c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37329#discussion_r175295113
X-GitHub-Login: jtojnar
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
> +#!${pkgs.runtimeShell}

Could you indent this? `''` strings will correctly remove the Nix indentation.
