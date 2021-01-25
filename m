From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Mon, 25 Jan 2021 15:09:24 +0000
Message-ID: <75866.rc563796178@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r563796178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/configure-socket-path.patch b/pkgs/misc/drivers/spacenavd/configure-socket-path.patch
> @@ -0,0 +1,105 @@
> [...]
> + }
> + 
> +@@ -173,3 +176,13 @@ int handle_uevents(fd_set *rset)
> + 
> + 	return 0;
> + }
> ++
> ++char *socket_path()

Similar to above, if we're not running as root and `$XDG_RUNTIME_DIR` is set, create in `$XDG_RUNTIME_DIR/spnav.sock`, otherwise fall back to the default location.
