From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bazel: fix darwin build on hydra"
Date: Fri, 13 Jul 2018 15:55:27 +0000
Message-ID: <43479.c404875281@nixpkgs.nixlore.dev>
In-Reply-To: <43479@nixpkgs.nixlore.dev>
References: <43479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43479#issuecomment-404875281
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By design bazel goes out of its way to ignore the user’s settings so some sort of hack is almost certainly needed

bazel has its own sandboxing and configuration mechanism. We can either make use of them, or hack the source to disable the sandboxing and pick up the configuration in the way we specify it in nix.

I went with the first approach, because I think it's cleaner, but it's possible to use the second approach by having two version of bazel: one with the hacks so that it can be used in nix, which can then be used to build one without hacks to be used outside of nix, skipping the `compile.sh` script.
