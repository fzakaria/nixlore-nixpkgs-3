From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:28:38 +0000
Message-ID: <25976.c302957484@nixpkgs.nixlore.dev>
In-Reply-To: <25976@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#issuecomment-302957484
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like probably the right thing.

My big concern is that in a lot of places where I've used ```stdenv.isDarwin``` what I really mean is _can I use MacOS features_. All of the ```darwin.apple_sdk.frameworks``` need to be available both on the **hostPlatform** and on the **targetPlatform** because they are just linking to the host's frameworks.

Another case that happens a lot is when you have inputs like ```systemd```, ```alsa```, and ```dbus``` that pretty much rely on Linux kernel features (although Homebrew somehow has gotten these to build). ```stdenv.isLinux``` when you actually probably want ```targetPlatform.isLinux```.
