From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 05:41:52 +0000
Message-ID: <15693.c221782640@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221782640
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, as the person who broke tmux on Mac - please accept my apologies.

Technically, this really isn't about Mac or Linux, but the existance of directories.

I don't know how the nix team members feel about generating different scripts based on host OS, but to me it seems a bit "dirty". I think the better option is to look for the existance of directories in the run wrapper script and then act accordingly. This way we don't make any assumptions about platforms.

It would then become something like:
- if `XDG_RUNTIME_DIR` is set, use that
- if `/run/user` exists, use that with `$(id -u)` appended
- otherwise just use `/tmp`

@joachifm - any comments?
