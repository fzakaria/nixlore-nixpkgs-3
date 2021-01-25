From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Mon, 25 Jan 2021 15:00:12 +0000
Message-ID: <75866.rc563789147@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.373c6ad893d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r563789147
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/configure-socket-path.patch b/pkgs/development/libraries/libspnav/configure-socket-path.patch
> @@ -0,0 +1,39 @@
> [...]
> +--- a/spnav.c
> ++++ b/spnav.c
> +@@ -36,7 +36,8 @@ OF SUCH DAMAGE.
> + #include <sys/select.h>
> + #include "spnav.h"
> +
> +-#define SPNAV_SOCK_PATH "/var/run/spnav.sock"
> ++#define DEFAULT_SPNAV_SOCK_PATH "/var/run/spnav.sock"

`/var/run` is a symlink to `/run`. Using `/var/run` is discouraged. If we touch this line anyways, we should change it to there.
