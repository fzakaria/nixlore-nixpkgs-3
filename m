From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 22 Dec 2019 16:17:59 +0000
Message-ID: <56255.c568277115@nixpkgs.nixlore.dev>
In-Reply-To: <56255@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#issuecomment-568277115
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If so, then it should probably be a `z ${cfg.stateDir}/logs/*` 6?? ...` - we don't want to set the executable bit on log files.

However, I also saw some `${cfg.stateDir}/*_temp` directories and am not certain if we want to chown/chmod them too, and with which permissions.
