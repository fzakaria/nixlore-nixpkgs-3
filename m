From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs hexl-mode
Date: Sat, 13 May 2017 16:20:05 +0000
Message-ID: <25756.c301258335@nixpkgs.nixlore.dev>
In-Reply-To: <25756@nixpkgs.nixlore.dev>
References: <25756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25756#issuecomment-301258335
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a bug in `wrapGAppsHook`. It is generating a wrapper for the directory `libexec/emacs`, probably because it is "executable" and so the wrapper generator thinks it should be wrapped.

EDIT: This has been fixed in master, it looks like we only need to backport that fix to release-17.03.
