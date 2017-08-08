From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 10:54:16 +0000
Message-ID: <28029.c320921508@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-320921508
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you move hardening args before command line args, now that hardening is not enabled outside nix-build environment? AFAIK programs often overspecify -O flags, and -O1 or -O0 will mess with hardening.

Assuming I interpreted the statements in #18995 correctly, some people were complaining about `-O` flags not working within builds, so I figured I'd try to address that.

As you point out, though, that does mean that the hardening would silently not apply if e.g. a Makefile sets `-O`. So, I'm thinking I should back out of that change, and within package definitions, people should just learn to unset the appropriate hardening flags if the target software requires, say, `-O` instead of `-O2` to work (and, of course, we should document that as a potential gotcha in the user guide).

I think I'll make that change soonish (hopefully several people can approve of and validate that idea).

And thanks for reviewing this :)
