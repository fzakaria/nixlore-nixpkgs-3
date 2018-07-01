From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sun, 01 Jul 2018 18:44:20 +0000
Message-ID: <42826.c401625076@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401625076
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work as threads are supported upstream on aarch64-linux and
apart from version bump, there were no changes in nixpkgs connected to
sbcl I think.

Unfortunately I can't see the log at
https://logs.nix.ci/?key=nixos/nixpkgs.42826&attempt_id=3369e726-9c3b-4618-9a3f-2c892eb5de88
as it doesn't work without Javascript.

I also don't have aarch64-linux machine to test this anymore.

It is also possible that sb-concurrency failure is transient.  Could it
be tested by grahamc just on aarch64-linux again?

Otherwise one could disable threadSupport on aarch64-linux.
