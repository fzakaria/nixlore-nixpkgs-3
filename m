From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.03/18.09 user-runtime-dir failure leaves system in bad state
Date: Fri, 28 Sep 2018 05:52:08 +0000
Message-ID: <47387.c425328712@nixpkgs.nixlore.dev>
In-Reply-To: <47387@nixpkgs.nixlore.dev>
References: <47387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47387#issuecomment-425328712
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am always at the tip of channels/nixos-unstable and just switching from the previous to the new channels/nixos-unstable triggered it (I've also had the problem before) so switching to  18.09 channel does not seem required to trigger it. IT should be marked as a blocker since losing /run/user/1000 kills the sound/makes neovim/nix-shell error out (when using pip) and other nice things.
Running `systemctl restart user-runtime-dir@1000.service` recreates it.
