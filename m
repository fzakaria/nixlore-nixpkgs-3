From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg-full: 4.1.4 -> 4.2
Date: Fri, 23 Aug 2019 08:46:15 +0000
Message-ID: <67205.c524230453@nixpkgs.nixlore.dev>
In-Reply-To: <67205@nixpkgs.nixlore.dev>
References: <67205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67205#issuecomment-524230453
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut are you sure that error message was from the build of `ffmpeg-full`? And if so: Could you have a look at it (I don't have a `darwin` system) / provide some additional information?

Also: Did the build of `4.1.4` succeed on your `darwin` setup (at least the `--disable-sse42` option was already present in `4.1.4`)?

The `darwin` build from `ofborg` did succeed (I assume it was either based on a different Nixpkgs commit or there's an important difference in the setup): https://github.com/NixOS/nixpkgs/pull/67205/checks?check_run_id=199575061

Only the `aarch64` build was failing, but due to a build failure in a dependency and the build for 4.1.4 was also failing: https://hydra.nixos.org/build/98821440
