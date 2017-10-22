From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] steam-chrootenv: change curl to gnutls, add libtbb
Date: Sun, 22 Oct 2017 19:21:24 +0000
Message-ID: <30653.c338502110@nixpkgs.nixlore.dev>
In-Reply-To: <30653@nixpkgs.nixlore.dev>
References: <30653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30653#issuecomment-338502110
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that the problem is that game doesn't launch with `nativeOnly = true` without the patch? Then those two libraries should be moved to [runtime-wrapped.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/steam/runtime-wrapped.nix#L9) instead. `curl` here is only used as an executable (EDIT: and as a library but only on the first stage of Steam loading), so the proper fix should be:

1. Replace `curl` in `runtime-wrapped.nix` (but not in `chrootenv.nix`);
2. Add `libtbb` to `runtime-wrapped.nix`.

Can you confirm that works for you?
