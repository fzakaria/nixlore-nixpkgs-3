From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Mon, 25 Jan 2021 15:06:13 +0000
Message-ID: <75866.rc563793600@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r563793600
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/configure-socket-path.patch b/pkgs/development/libraries/libspnav/configure-socket-path.patch
> @@ -0,0 +1,39 @@
> [...]
> ++++ b/spnav.c
> +@@ -36,7 +36,8 @@ OF SUCH DAMAGE.
> + #include <sys/select.h>
> + #include "spnav.h"
> +
> +-#define SPNAV_SOCK_PATH "/var/run/spnav.sock"
> ++#define DEFAULT_SPNAV_SOCK_PATH "/var/run/spnav.sock"
> ++#define SPNAV_SOCK_PATH_ENV "SPNAVD_SOCK_LOCATION"

I wouldn't go with having to invoke applications with an environment variable, but just prope `$XDG_RUNTIME_DIR/spnav.sock` if `$XDG_RUNTIME_DIR` is set (which is the case in a user session), and then fall back to `/run/spnav.sock`.
