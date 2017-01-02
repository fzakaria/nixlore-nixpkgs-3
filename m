From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Mon, 02 Jan 2017 18:56:10 +0000
Message-ID: <183.c270008373@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-270008373
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is also a second major fault in /bin/sh and sandboxes, if you need to build a missing output of the glibc /bin/sh uses, the entire glibc has to be rebuilt, so ${glibc.lib} is omitted from the sandbox, and now /bin/sh is broken

99% of the time, the binary cache will have you covered, but if you aren't getting glibc from the cache for whatever reason, and you nix-collect-garbage one of glibc's outputs, your screwed

only way out is to make sure the build uses a different glibc from /bin/sh (so sh has to be held behind a mass-rebuild)
