From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmobar: tzdata patch
Date: Sun, 17 Nov 2019 03:13:13 +0000
Message-ID: <73510.c554698802@nixpkgs.nixlore.dev>
In-Reply-To: <73510@nixpkgs.nixlore.dev>
References: <73510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73510#issuecomment-554698802
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa Thanks for this fix!

Could you create an issue on the xmobar issue tracker saying that we would like an officially supported way of changing the path to `zoneinfo`?  Maybe like a command line flag or environment variable so we could set it at runtime.  Or they could provide us with a configure flag that we could set at compile time with `--ghc-option=-DZONEINFO_PATH`.

Also, I just checked on my system, and it looks like there is a `TZDIR` environment variable defined.  Maybe that is a well-supported thing in the Linux ecosystem?  Maybe xmobar could just use that?

And then please link to this issue in a comment in the `pkgs/development/haskell-modules/configuration-nix.nix` file.
