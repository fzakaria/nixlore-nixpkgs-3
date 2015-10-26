From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-shell start bash
Date: Mon, 26 Oct 2015 08:24:01 +0000
Message-ID: <10619.c151057740@nixpkgs.nixlore.dev>
In-Reply-To: <10619@nixpkgs.nixlore.dev>
References: <10619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10619#issuecomment-151057740
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PR for that at nixos/nix#545.  The main thing that doesn't work is running `unpackPhase`, `configurePhase`, etc., from zsh as those are bash functions and not easily portable.  However if you just want to `nix-shell -p some-package`, then it works great.

EDIT: oops, wrong issue number.
