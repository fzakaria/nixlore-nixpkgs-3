From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: init at 0.1.1
Date: Sat, 14 Oct 2017 16:09:00 +0000
Message-ID: <30409.c336645134@nixpkgs.nixlore.dev>
In-Reply-To: <30409@nixpkgs.nixlore.dev>
References: <30409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30409#issuecomment-336645134
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated the expression for `darwin` to add `AppKit` which [failed before](https://travis-ci.org/NixOS/nixpkgs/jobs/287934592#L1939). If this doesn't work, I'd like to hear some suggestions from a Mac-user.

**Edit:** Adding `darwin.apple_sdk.frameworks.AppKit` as a `buildInput` for `darwin` haven't changed a thing. The error is still the same: `fatal error: module 'AppKit' not found`

**Edit 2:** I've restricted `platforms = platforms.linux` because I don't exactly know what the problem with MacOS is and there aren't much hits for `AppKit` in the `nixpkgs`. If some Mac-user wants to work on this, I'm happy to welcome your changes.
