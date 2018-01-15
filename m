From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: How to install nix in home (on another distribution
Date: Mon, 15 Jan 2018 20:24:50 +0000
Message-ID: <13185.c357781584@nixpkgs.nixlore.dev>
In-Reply-To: <13185@nixpkgs.nixlore.dev>
References: <13185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13185#issuecomment-357781584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the -b option is needed:

mkdir -m 0755 ~/.nix
./proot_5.1.1_x86_64_rc2--no-seccomp -b ~/.nix:/nix

Now it should be possible to run the standard nix package manager install instructions

N.B. Be sure to fully logout after installing nix so that .nix-profile is loaded.
