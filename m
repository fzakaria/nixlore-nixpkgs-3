From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling IBus doesn't put ibus-setup in $PATH
Date: Thu, 09 Nov 2017 21:08:39 +0000
Message-ID: <30265.c343291885@nixpkgs.nixlore.dev>
In-Reply-To: <30265@nixpkgs.nixlore.dev>
References: <30265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30265#issuecomment-343291885
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see @unode describes exactly what I reported in #31454.

> With regards to the point about closure size being too large, are there any viable solution/workaround?

Conceivably, we could patch `ibus` so that we can specify some other path for `ibus-setup` via an environment variable (e.g. `$NIX_IBUS_SETUP_PATH`), and then the NixOS module could properly set up that env var. That would pull Python out of the `ibus` closure, as desired.

@edolstra How does that sound?
