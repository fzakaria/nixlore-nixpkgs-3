From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Mon, 25 Jan 2021 15:07:27 +0000
Message-ID: <75866.rc563794579@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r563794579
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/configure-socket-path.patch b/pkgs/development/libraries/libspnav/configure-socket-path.patch
> @@ -0,0 +1,39 @@
> [...]
> +@@ -70,6 +71,15 @@ static struct event_node *ev_queue, *ev_queue_tail;
> + /* AF_UNIX socket used for alternative communication with daemon */
> + static int sock = -1;
> +
> ++static char *socket_path()
> ++{
> ++	char *location;
> ++	if((location = getenv(SPNAV_SOCK_PATH_ENV))) {

See comment above - look in `$XDG_RUNTIME_DIR/spnav.sock` if exists, then fall back to the system-wide location.
