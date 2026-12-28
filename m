From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init; nixos/river-classic: river -> river-classic
Date: Mon, 28 Dec 2026 20:51:03 +0000
Message-ID: <602184.c8163916522@nixpkgs.nixlore.dev>
In-Reply-To: <602184@nixpkgs.nixlore.dev>
References: <602184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602184#issuecomment-8163916522
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228205103.g1C0y3eO9ceyCC5DxMNStajmXAxOgqWgp0iTJUcuuAw@z>

@evanwporter Just checked out this PR and it worked just fine for me to launch `rhine`. I disabled my old `init` script so that this module could step in and do whatever it wants.

Using the following, rhine shows up as valid desktop session (which is something I've struggled to get set up for some time) and it launches my existing `rhine` config.

``` nix
programs.river = {
  enable = true;
  windowManager = pkgs.rhine;
};
```
Edited: removed the bit about the init script. I can see that this module builds a desktop file that launches the window manager in question, so the traditional river init script isn't used at all.
