From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapper machinery should produce a tiny compiled binary
Date: Wed, 17 May 2017 13:09:44 +0000
Message-ID: <23018.c302084888@nixpkgs.nixlore.dev>
In-Reply-To: <23018@nixpkgs.nixlore.dev>
References: <23018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23018#issuecomment-302084888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been several occasions where we discussed this, though I can't find them quickly.  What I remember:
 - sometimes the shebang is too long #10854
 - many people like the wrappers to be human-readable (in some way)

IIRC there was a suggestion of compiling a tiny C file that would simply find the "wrapper script" according to some fixed relative-path scheme and execute the interpreter (bash) with the script, perhaps via parsing the shebang line.  Obviously, that would would *add* another exec rather than save it. (Wrappers don't fork IIRC and I don't see a use for doing so.)
