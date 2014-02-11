From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add libchewing, ibus-chewing and ibus module.
Date: Tue, 11 Feb 2014 22:31:34 +0000
Message-ID: <1713.c34816565@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713#issuecomment-34816565
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just figured that ibus will actually cache the path to its components' executable in `~/.cache/ibus/bus/registry`, which means that it will break every time its components are upgraded...

We have to find a way to workaround this. Maybe the executables should be symlinked into `/run/current-system/sw` and its components XML needs to be modified to point there during fixupPhase.
