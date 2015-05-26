From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Tue, 26 May 2015 12:05:42 +0000
Message-ID: <7993.c105500573@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-105500573
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I've renamed `extraBinds` to `bindMounts` and changed the syntax from a list to an attribute set like `fileSystems` as you suggested. Ideally, to incorporate this into `fileSystems` is a good idea, but it's too intrusive change for me as a nixos newbie to proceed ;-) 

@copumpkin This is using the `--bind` or `--bind-ro` option of `systemd-nspawn`, which I think uses `mount --bind` internally. I am not sure though.

@lethalman Using `extraFlags` was the very first idea I actually tried. At least, the current nixos code that deal with `extraFlags` need to be changed, and I think that this feature is quite good for generic purpose, so I separated it out. Still, additional support for user-defined `extraFlags` should be good for some expert usage.
