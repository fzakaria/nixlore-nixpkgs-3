From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-size: nix-serve: include bzip2 on PATH
Date: Tue, 02 Feb 2016 16:59:30 +0000
Message-ID: <12771.c178686969@nixpkgs.nixlore.dev>
In-Reply-To: <12771@nixpkgs.nixlore.dev>
References: <12771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12771#issuecomment-178686969
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Well, the wrapper script was missing bzip2, so if you weren't using the systemd service, it was already broken. But @dezgeg pointed out (rightly) that _all_ systemd services are having their PATH set improperly; we should be doing `map (pkg: pkg.bin or pkg) pkgs` for the packages listed there.
