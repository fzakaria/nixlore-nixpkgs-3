From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Fri, 01 Sep 2017 19:58:30 +0000
Message-ID: <28796.c326671118@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#issuecomment-326671118
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the definition of GMime 2.6 and it has the `propagateBuildInputs` with glib in it. Then I checked out the [release-17.03 branch](/nixos/nixpkgs/tree/release-17.03), removed that line from GMime, tried building notmuch 0.23.5, and it can't detect neither GMime 2.6 nor GLib.

The option was introduced in f4c84b3cf98, but nothing in the commit explains why it was introduced. At that moment notmuch still had a glib as a dependency, but it was lost in the transition from 0.20 to 0.22 in commit 58771c0fe684b0e8e3dff3978a0279e769340bf2, with no explanation.

The correct solution seems to be getting rid of `propagateBuildDependencies` in gmime and fix every package that might break, but I would settle with gmime3 being as it is for now and fix packages that use it.

What do you think?
