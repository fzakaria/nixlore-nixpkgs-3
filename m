From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: prevent VNC workers from restarting containers
Date: Thu, 24 Dec 2026 14:27:00 +0000
Message-ID: <578580.c8036177209@nixpkgs.nixlore.dev>
In-Reply-To: <578580@nixpkgs.nixlore.dev>
References: <578580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578580#issuecomment-8036177209
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@tfc](https://github.com/tfc) do you happen to know if the "execute() starts instance" thing was something you just took over from the old Perl codebase or if there was a reason for introducing it in the past few years? I'm wondering if we should just throw and for foundational code like the VNC client we catch and shut the vnc client down too.

took over from the perl codebase. 

removing this behavior with a loud throw might be the right thing to do. This will annoy a lot of people who depend on this behavior but a good explanation in the exception will make it easy to fix.
