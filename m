From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Supertab (vim plugin) is broken in NixOS 17.03
Date: Tue, 28 Mar 2017 19:08:20 +0000
Message-ID: <24336.c289873335@nixpkgs.nixlore.dev>
In-Reply-To: <24336@nixpkgs.nixlore.dev>
References: <24336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24336#issuecomment-289873335
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was right - commit 936a6c0f8f016f74425b2a6175f904d77b08df84 is the breaking commit; it switches a bunch of git fetch paths from git:// to http://, and also bumps a bunch of versions.  Notably for this, it bumps youcompleteme from 1d1a4f4cff04ed32ab924dda20666e67eabdefb4 to 39659caf34c664c7419cadb41cb813158e0749fa; switching back to the old version fixes it.  It looks like the newest version also works; I'll make sure of that and submit a PR to upgrade it if so.
