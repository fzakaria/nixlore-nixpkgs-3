From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Tue, 23 Aug 2016 12:24:10 +0000
Message-ID: <11484.c241713764@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241713764
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for showing some interest! I thought this was dead.

Problems with the implementation presented here:
- it doesn't generate errors on encountered cycles (I have a local
  version that does that),
- `fsBefore` is, strictly speaking, incorrect (algebraically, UNIX paths
  are lists separated via "/", not strings, e.g. "/dev/ab" is not a
  parent of "/dev/abc"). I'm pretty sure I can fix that.
- Pretty much no interest till now.

Anyway, do you need anything else for sets in #17822 (which is pretty
nice, btw) or the current state rebased onto master suffices?
