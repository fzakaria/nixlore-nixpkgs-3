From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Wed, 22 Jan 2020 22:26:16 +0000
Message-ID: <75539.c577415355@nixpkgs.nixlore.dev>
In-Reply-To: <75539@nixpkgs.nixlore.dev>
References: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539#issuecomment-577415355
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch feel free to make a PR for the rename/move.

> Not entirely sure what the separation in renderList/Option/Bool is for

It's for overriding the convention, for example to allow `x = false` to be rendered as `--no-x`.

Re POSIX: it does seem to be GNU, at least according to GNU.

> GNU adds long options to these conventions. Long options consist of ‘--’ followed by a name made of alphanumeric characters and dashes.

-- https://www.gnu.org/software/libc/manual/html_node/Argument-Syntax.html

I'd welcome a more generic term than GNU, but I don't know of any that implies long options.
