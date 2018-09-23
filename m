From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1
Date: Sun, 23 Sep 2018 02:29:25 +0000
Message-ID: <47175.c423787121@nixpkgs.nixlore.dev>
In-Reply-To: <47175@nixpkgs.nixlore.dev>
References: <47175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47175#issuecomment-423787121
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

`lib.optional`, when false, will still change the environment when adding a new attribute. That is because `lib.optionla` returns an empty list. This sets `preConfigure` to `[]`,  which in turn, in bash, will be `preConfigure=`. The `glfw` derivation *did* change for macOS, though largely a no-op.

* * *

As far as backporting to 18.09, I'm all for, assuming this is the right fix for the issue. Ping me for the backport after someone else with the OpenGL infrastructure knowledge has approved (and possibly merged) this PR. I'm not sure I know how to verify the validity of the change.
