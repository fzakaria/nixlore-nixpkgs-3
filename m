From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OverlayFS broken on NixOS Kernel 4.19 and 4.20
Date: Sun, 24 Feb 2019 22:39:29 +0000
Message-ID: <54509.c466825121@nixpkgs.nixlore.dev>
In-Reply-To: <54509@nixpkgs.nixlore.dev>
References: <54509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54509#issuecomment-466825121
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst this _particular_ issue shouldn't affect 18.09, and what you are experiencing shouldn't be this issue considering (1) the faulty revert patch was reverted (2) the current issue affects the testing infra. (To be fair, your comment could be about the testing infra, it's unspecified if it's your system boot or a VM.)

Though, I'm not downplaying whatever issue you're facing! In fact, let's try and figure out what's going on. Ideally, open an issue with the following information (and mention me and this issue in the body).

 * Do previous generations boot fine?
 * This was after a fresh update of 18.09, right?
 * Which kernel is your system configured to use? (`nix eval --raw '(import <nixos/nixos> {}).options.boot.kernelPackages.value.kernel'`)
 * What's the output of `nix-info`?
