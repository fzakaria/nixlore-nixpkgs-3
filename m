From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-channel --update && nix-env -u` caused one package to be replaced with another identically named one
Date: Tue, 22 Oct 2019 18:25:29 +0000
Message-ID: <71682.c545092309@nixpkgs.nixlore.dev>
In-Reply-To: <71682@nixpkgs.nixlore.dev>
References: <71682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71682#issuecomment-545092309
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, by names I mean the name in the derivation  (eg. `nixpkgs.dex.name` without the version). `nix-env --upgrade` simply doesn't use attribute paths (`.` separated path). Same goes for `nix-env --install`, but there you can supply `-A` to tell it to use attribute paths, which as far as I know doesn't work with `--upgrade` as it lacks the required information.

It would indeed be nice if it used meta.position to decide between name collisions though (didn't know it stored that info at all :).
