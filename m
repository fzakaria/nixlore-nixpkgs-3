From: "drvirgilio" <drvirgilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: xwayland
Date: Thu, 20 Nov 2014 12:22:43 +0000
Message-ID: <5061.c63800287@nixpkgs.nixlore.dev>
In-Reply-To: <5061@nixpkgs.nixlore.dev>
References: <5061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5061#issuecomment-63800287
X-GitHub-Login: drvirgilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variables can be used to override where xserver looks for `xkbcomp`. However, if weston is started without those environment variables set, it uses a default, which I set using those configure flags.
I changed `--with-xkb-output` flag to be the same as xorgserver. Note without setting the flag it defaults to a path relative to `xkb-path` which cannot work.

I also added a xwayland as a dependency for weston. I assumed that westonLite shouldn't pull in xwayland, however I'm not familiar with its use case.
