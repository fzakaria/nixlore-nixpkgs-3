From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Fri, 16 Feb 2018 11:21:54 +0000
Message-ID: <22357.c366210276@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-366210276
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat nope sometimes it happens that 1.1.0 functions get called with structs from 1.0.2 or the other way round resulting in segfaults at runtime from what we have seen.

@peti there is by far too much breakage, a lot of it at runtime; we have been running on openssl 1.1 for ~6 months and constantly have problems, many of them being rather hard to fix. This needs more work here, as I've said I'll be continuing this after I have finished two other things that currently are more important. But we at mayflower definitely want to see this in nixos/nixpkgs master, too, as that is our largest diff to upstream currently, but this simply isn't ready, yet. (@fpletz has the same opinion on this, too btw; I've just had a chat with him about this)

gcc-7 is much easier as it should only be build-time breakage and most of it fixed by simply adding a `-Wno-whatever`, I think that could still manage 18.03., that is the standard fixing we do in every stabilisation phase.
