From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Sun, 05 Jan 2020 10:03:59 +0000
Message-ID: <75539.c570895774@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-570895774
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could extract a function `toGNUCommandLine` from this: `encodeGNUCommandLine = a: escapeShellArgs (toGNUCommandLine a)`

`toGNUCommandLine` will then be usable with structured attrs.

This will require a preceding space as in `the-cmd ${encodeGNUCommandLine attrs}`, but that's good because it's consistent with `escapeShellArgs` and the shell itself.
