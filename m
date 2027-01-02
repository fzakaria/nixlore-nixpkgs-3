From: "funsafemath" <funsafemath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: migrate to use overlayfs
Date: Sat, 02 Jan 2027 01:41:35 +0000
Message-ID: <570566.c8295983068@nixpkgs.nixlore.dev>
In-Reply-To: <570566@nixpkgs.nixlore.dev>
References: <570566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570566#issuecomment-8295983068
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would it be possible to also get rid of the bash here? spawning child processes is a bit expensive, and it takes ~250 ms to create 18 wrappers on my computer, which slows down the boot

(or i guess you could spawn a subshell for each wrapper but uh)
