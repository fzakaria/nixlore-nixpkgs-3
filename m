From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix steam on x86_64
Date: Sun, 15 Jun 2014 19:45:17 +0000
Message-ID: <2355.c46125645@nixpkgs.nixlore.dev>
In-Reply-To: <2355@nixpkgs.nixlore.dev>
References: <2355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2355#issuecomment-46125645
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My patches do not touch the chroot userland scritps. But their seem to be two possible causes for the error.
1. The chroot was not completely destroyed prior to the init call. Make sure to use
   destroy-steam-chrootenv before and ensure that /run/chrootenv/steam is empty or not present.
   Linux seems to have problems figuring out which files are still in use with all that mount/symlink
   stuff and sometimes prohibits the needed unmounts. This sometimes causes such error
   messages.
2. I have added fontconfig to the steam chrootenv. This may be the problem but its curiously
   not one on my installation. I have added it recently cause of a bug in steam which should be
   fixed in the meanwhile so it may be safe to remove it. If 1. does not apply then try commenting
   out line 28 (pkgs.fontconfig) in pkgs/games/steam/chrootenv.nix

Please report back which one solves the problem if it is 2. I will apply it in a new patch after I have tested it on my system.
