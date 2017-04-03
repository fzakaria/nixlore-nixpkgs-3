From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: is it OK to run "nixos-rebuild switch" during a dd disk dump?
Date: Mon, 03 Apr 2017 20:19:00 +0000
Message-ID: <24603.c291261317@nixpkgs.nixlore.dev>
In-Reply-To: <24603@nixpkgs.nixlore.dev>
References: <24603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24603#issuecomment-291261317
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Nix rebuild shouldn't affect anything currently running, since the only stateful thing it does is flip around a few symlinks. That said, to stay on the safe side, you could run `nixos-rebuild boot` while it's copying to download and build everything, and then run `nixos-rebuild switch` later to actually apply the changes.
