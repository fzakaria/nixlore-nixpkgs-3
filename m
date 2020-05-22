From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Fri, 22 May 2020 05:42:47 +0000
Message-ID: <88136.c632495039@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-632495039
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar argument a while ago at https://github.com/NixOS/nixpkgs/pull/85640  . My personal opinion, is that specifically for `$PATH`, if a program does nothing more then use a certain executable from `$PATH` and that executable is not needed for the most basic functionality of the program, then it's easier for most people if it'll use the `$PATH` of the calling environment as expected by most people and as it is in every other "normal" distro.

The idea is that I think most users expect their installations to have an effect on the usage of an executable by another program. Not to mention recompilation. 

Hence I'd vote for even removing any `$PATH` modifications in the wrapper, but as this will be incompatible with what some users' usage of this derivation, the least we can do is to use `--suffix` and not `--prefix`.
