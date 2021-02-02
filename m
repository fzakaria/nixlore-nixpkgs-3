From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Tue, 02 Feb 2021 22:54:41 +0000
Message-ID: <75866.rc568987868@nixpkgs.nixlore.dev>
In-Reply-To: <75866.rc568944108@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.rc568944108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r568987868
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/configure-socket-path.patch b/pkgs/misc/drivers/spacenavd/configure-socket-path.patch
> @@ -0,0 +1,118 @@
> [...]
> + 
> + 	return 0;
> + }
> ++
> ++char *socket_path(void)
> ++{
> ++	char *xdg_runtime_dir;
> ++	if((xdg_runtime_dir = getenv("XDG_RUNTIME_DIR"))) {

Yes, but it's only allocated once, so it should not be a problem.
