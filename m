From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: init -> 2.1.0
Date: Sun, 28 Feb 2016 12:56:34 +0000
Message-ID: <12071.c189864764@nixpkgs.nixlore.dev>
In-Reply-To: <12071@nixpkgs.nixlore.dev>
References: <12071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12071#issuecomment-189864764
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars either patch the Makefile or remove it after install: `postInstall = "rm -rf $out/var";`. The issue is that the /nix/store is mounter read-only and you are never supposed to write to it (only the nix-daemon can do such thing).
After install if the binary complains that /var/lib/softhsm/tokens doesn't exist, you could make a wrapper that `mkdir -p /var/lib/softhsm/tokens` before executing the program.
