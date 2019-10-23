From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Wed, 23 Oct 2019 14:15:28 +0000
Message-ID: <71612.c545465222@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545465222
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva I'm not sure if `hydra` is building `bazel.tests`, but https://github.com/NixOS/nixpkgs/issues/70994 was opened because it already was failing on master (according to ofborg's CI).

It might be this PR introduces another breakage on top of the existing one, since tests were already broken on macos, I don't think we should block other bazel PRs if tests on `x86_64-linux` and `aarch64-linux` still pass.

Of course, https://github.com/NixOS/nixpkgs/issues/70994 should be fixed, but at least @Profpatsch and I don't have a MacOS around to interactively debug this - if you could fine some time to dig into it, that would be very much appreciated.
