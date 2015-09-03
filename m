From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Thu, 03 Sep 2015 18:00:01 +0000
Message-ID: <9607.c137529116@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137529116
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we agree that we would like to truly have the flags as _lists of strings_ in future. Why not have that formulation now, to announce that intention, but we should add a note that spaces in these strings aren't supported (yet). Then we can improve the implementation later.

(Out of scope of this PR.) Note that our stdenv does accept e.g. `configureFlagsArray` already, treated as a bash array. I only don't know of a comfortable way of defining it, and I directly can't see how to pass arrays without modifications on the nix level. Actually, all nix arrays might be just passed as bash arrays into the builder, but I imagine we would need to have a switch somewhere in the `derive` primitive to maintain backward compatibility.
