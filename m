From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Wed, 04 Sep 2019 12:21:36 +0000
Message-ID: <60219.c527876168@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527876168
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I got around to taking the symlink approach with `systemd.tmpfiles.rules`. It works, but it is deceptively complicated, and it quickly became apparent that this is really not what `systemd-tmpfiles` is designed for. Here's a bit of a post-mortem, so to speak:

Initially, I went with just a directory entry for `/srv/acme` (with the same user and owner that I have the acme services running as), and a symlink entry for `/var/lib/acme -> /srv/acme`, but this caused an issue.

Namely, I was back to getting the "unsafe path transition" warnings. And while this is just a *warning* for `systemd-tmpfiles`, and it still creates the path(s), it is an *error* for NixOS because the non-0 return code causes the activation script snippet to fail, which means the system profile activation does not continue.

The cause of the warning was: `systemd-tmpfiles` will ensure that `leading directories are implicitly created if needed`, but they will be `owned by root with an access mode of 0755`. As a result, there was an unsafe path transition going from `/srv/acme` to `/srv/acme/acme-challenge`, because the latter is `implicitly created` as root on the way to making `/var/lib/acme/acme-challenge/.well-known/acme-challenge` (through the symlink).

`man tmpfiles.d` says `In order to create [the leading directories] with different modes or ownership make sure to add appropriate d lines`, so I wrote a Nix helper to map a portion of a path to a list of largely identical `systemd.tmpfiles.rules` directory creation lines. I do note an issue with this approach currently:
If you have two separate entries creating the same directory with different permissions or ownership, you'll get a warning on stderr to that effect during activation, but it appears the return code is still 0, so it is non-obvious.
We could solve that in NixOS by making `systemd.tmpfiles.rules` a structured `attrsOf tmpfileRuleType` instead of a `listOf str`, and I would strongly suggest this be done if the recommendation going forward is to handle service/etc. directory creation using `systemd.tmpfiles.rules`. It would also then be possible to catch some potential "unsafe path transitions" at eval-time.

All up: I do think that using a tool designed to declaratively manipulate a filesystem is the right approach to solving this kind of issue in NixOS, but that using `systemd-tmpfiles` as-is may not be. It ended up taking about as much testing and handling of edge cases as I expected a hand-written, imperative approach would have.
