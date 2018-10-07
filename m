From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: use correct config for armv7l-hf-multiplatform
Date: Sun, 07 Oct 2018 18:56:50 +0000
Message-ID: <47980.c427677575@nixpkgs.nixlore.dev>
In-Reply-To: <47980@nixpkgs.nixlore.dev>
References: <47980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47980#issuecomment-427677575
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way or another, we almost certainly need to make it so `hostPlatform.system = "armv7l-linux"`. I'm not sure what you are planning to change in the `meta.platforms` check, but that alone won't be enough to fix the problem. There are many other places that use the value of `hostPlatform.system` to decide how to build a package, and they won't work correctly with "armv7a-linux".

It also seems like the cross system should match the native system, so I don't see a reason for using "armv7a-unknown-linux-gnueabihf" for cross unless we are going to change how elaboration from `builtins.currentSystem` works.
