From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Wed, 06 Mar 2019 21:52:31 +0000
Message-ID: <56565.rc263151866@nixpkgs.nixlore.dev>
In-Reply-To: <56565.patch.9f7f367bf5c1@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev> <56565.patch.9f7f367bf5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#discussion_r263151866
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -80,73 +83,49 @@ in
> [...]
> +        PLEX_DATADIR=cfg.dataDir;
> +        PLEX_PLUGINS=concatMapStringsSep ":" builtins.toString cfg.extraPlugins;
> +
> +        # The following variables should be set by the FHS userenv script:
> +        #   PLEX_MEDIA_SERVER_APPLICATION_SUPPORT_DIR
> +        #   PLEX_MEDIA_SERVER_HOME
> +
> +        # Allow using OpenGL drivers; the Plex LD_LIBRARY_PATH is added by the

This is comment might be missleading as the primary purpose is to give access to GPU accelerated transcoding via CUDA or similar. I'm not sure OpenGL is used at all by Plex, it's just that the directory is named like this.

Proposed comment: `Allow acces to GPU acceleration`
