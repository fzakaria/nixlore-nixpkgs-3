From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] pkgs: pulseaudio -> pressureaudio; nixos: override when running a daemon
Date: Sat, 24 Feb 2018 10:45:29 +0000
Message-ID: <35374.c368219387@nixpkgs.nixlore.dev>
In-Reply-To: <35374@nixpkgs.nixlore.dev>
References: <35374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35374#issuecomment-368219387
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the reasoning behind glvnd - you can have multiple screens and LD_LIBRARY_PATH is not per-screen.

Note, however, that we will still need an out-of-band way to provide vendor libGLs to glvnd (or else setting it up will cause only-for-your-system mass-rebuild, so no determinism added here) and it will still do the same thing internally (I mean, all it does is just dynamically links those functions).

What is the reasoning behind your argument against this? You can't run two PulseAudio daemons at the same time.

Also not that GL and this PR are not the two users of the mechanism. "sane" module in NixOS does this for the same reason.
