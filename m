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
Message-ID: <20261228205103.ICZsCsAtbbziFSI-bW7RLHq2TBHq6-KE-qUOQZeXwYI@z>

@evanwporter Just checked out this PR and it worked just fine for me to launch `rhine`. I disabled my old `init` script so that this module could step in and do whatever it wants.

Using the following, rhine shows up as valid desktop session (which is something I've struggled to get set up for some time, but it could just be the display managers I'm using) and it launches my existing `rhine` config.

``` nix
programs.river = {
  enable = true;
  windowManager = pkgs.rhine;
};
```

One thing that would be kind of nice (probably for a future release), is the ability to add extra commands to the end of the river init script, that way I can launch things like a shell or a bar all from the same location. I currently use my existing `~/.config/river/init` script so I can launch DMS, for example. 

It's not strictly required as I can use my existing `river.rh` to do the same, but it could be useful to someone.

From my current `config.rh`

```
startup [
    dbus-update-activation-environment --all --systemd
    dms run
    channel
    swayidle -w timeout 300 'dms ipc lock lock' before-sleep 'dms ipc lock lock'
]
```
