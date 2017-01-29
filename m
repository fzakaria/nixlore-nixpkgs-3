From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot set up Thunderbird with Gmail on one NixOS machine (but can on another one)
Date: Sun, 29 Jan 2017 08:26:07 +0000
Message-ID: <22229.c275900784@nixpkgs.nixlore.dev>
In-Reply-To: <22229@nixpkgs.nixlore.dev>
References: <22229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22229#issuecomment-275900784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexeymuranov: well, first... do you actually have binaries from Ubuntu mounted on some standard paths in NixOS? I mean mainly`/usr/**`. If so, it might generally help to avoid that.

In any case, you can check the opened files by filtering the strace output, e.g. `cat thunderbird.log | grep '^open' | grep -v '/nix/store\|/run/opengl\|ENOENT' | sort -u | less` or search for `/usr/` paths in there directly.
