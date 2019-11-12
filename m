From: "robashton" <robashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Tue, 12 Nov 2019 00:21:47 +0000
Message-ID: <73236.c552677591@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552677591
X-GitHub-Login: robashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I've got something that works locally (I haven't worked out how to get the iteration time down - the examples with nix-env I saw don't let me do the test I want to do (postFixup), so I have to keep building the darned thing from scratch to get that step to run in a directory where it's allowed, I'm sure I'll work that out at some point.

Anyway, the culprit seems to be libigfxcmrt.so and I can probably get away with just patching that library (rpaths and such not being inherited for dynamically loaded libraries). I've got a nice simple test set up once the build takes place, so I just need to narrow down what libraries are dynamically loaded and under what circumstances and then make those libraries optional if they are so, I'm not convinced libdrm is optional so that might just be X11 in the end.
