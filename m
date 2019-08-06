From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 3.4.14 -> 4.0.5
Date: Tue, 06 Aug 2019 19:11:25 +0000
Message-ID: <66224.rc311229542@nixpkgs.nixlore.dev>
In-Reply-To: <66224.patch.f38f605396d5@nixpkgs.nixlore.dev>
References: <66224@nixpkgs.nixlore.dev> <66224.patch.f38f605396d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66224#discussion_r311229542
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgpool/pgpool.patch b/pkgs/servers/sql/pgpool/pgpool.patch
> @@ -0,0 +1,33 @@
> [...]
> +index a24cad85..ae29554e 100644
> +--- a/src/watchdog/wd_lifecheck.c
> ++++ b/src/watchdog/wd_lifecheck.c
> +@@ -26,6 +26,7 @@
> + #include <ctype.h>
> + #include <time.h>
> + #include <string.h>
> ++#include <stdint.h>

Is this still required? We have glibc 2.27 by default now
