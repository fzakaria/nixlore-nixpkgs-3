From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifyd: 0.2.11 -> 0.2.14
Date: Sat, 21 Sep 2019 12:49:21 +0000
Message-ID: <69193.c533795578@nixpkgs.nixlore.dev>
In-Reply-To: <69193@nixpkgs.nixlore.dev>
References: <69193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69193#issuecomment-533795578
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build on Darwin, nice! Comments:

- Perhaps split this into two commits? One doing the version bump and one fixing the build on Darwin? At least indicate in commit message that this is not just a version bump.

- On MacOS I need to use the flag `--backend portaudio`, otherwise I get the error `Unknown backend: alsa`. I guess ALSA is not available for Darwin so perhaps it would make sense to create a wrapper on Darwin (that would simply run something like `spotifyd --backend portaudio $@`)? We could merge this without that however.
