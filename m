From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Sat, 19 May 2018 19:54:05 +0000
Message-ID: <40738.c390428610@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738#issuecomment-390428610
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it okay to hold off on this? In staging, we have a getconf provided by unix-tools.nix:

https://github.com/NixOS/nixpkgs/blob/staging/pkgs/top-level/unix-tools.nix#L50-L54

It should be a drop-in replacement, not needing the "small" hacks. unixtools.* should just be single binaries - no runCommand needed.
