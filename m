From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doas: let wheel keepEnv by default
Date: Thu, 21 May 2020 22:25:28 +0000
Message-ID: <88546.c632377480@nixpkgs.nixlore.dev>
In-Reply-To: <88546@nixpkgs.nixlore.dev>
References: <88546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88546#issuecomment-632377480
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`SETENV: ALL` is what allows a user to `sudo -E` (and thereby preserve their environment). Without that, `sudo` turns them away at the gate.

`doas` has no way to let a user say "I'm allowed to keep my environment, please let me do so" like `sudo -E` does -- it's either you get to keep your environment during invocation, or you don't.

I personally think this is fine, but open to hearing reasons why this might be a bad idea. After all, I could just add `keepEnv` to my local rules (like I currently do).
