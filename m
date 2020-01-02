From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grandorgue: init at 0.3.1-r2333
Date: Thu, 02 Jan 2020 21:36:54 +0000
Message-ID: <76824.r337858449@nixpkgs.nixlore.dev>
In-Reply-To: <76824@nixpkgs.nixlore.dev>
References: <76824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76824#pullrequestreview-337858449
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.
The package looks good, except for one nitpick.
I built grandOrgue with nix-review and it seems to work (makes organ-like sound), except that I get this scary warning at startup:
```
RtMidi error: MidiInAlsa::initialize: error creating ALSA sequencer client object.
RtMidi error: MidiOutAlsa::initialize: error creating ALSA sequencer client object.
```
Not sure if it is normal.
I am also intrigued at how the open file dialog works even without `wrapGAppsHook`, but since it works, let's not change anything in this regard.
