From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix determinism with leaveDotGit
Date: Sun, 02 Nov 2014 10:32:15 +0000
Message-ID: <4767.c61400896@nixpkgs.nixlore.dev>
In-Reply-To: <4767@nixpkgs.nixlore.dev>
References: <4767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4767#issuecomment-61400896
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great! Happy to see I'm wrong with #4752.

As for the index, the non-determinism comes from timestamps. I started studying the binary format of the index (a fixed sequence that is repeated, and a checksum at the end), but it didn't seem worth it to go in that direction.

Another way might be to find a way to run git with a fake time, but I don't know if it's doable.
