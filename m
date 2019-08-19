From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting Python Extensions to GDB
Date: Mon, 19 Aug 2019 16:10:17 +0000
Message-ID: <48809.c522645994@nixpkgs.nixlore.dev>
In-Reply-To: <48809@nixpkgs.nixlore.dev>
References: <48809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48809#issuecomment-522645994
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this to work by manually sourcing in gdb the appropriate python file contained in the cpython repository (search for "py-bt"), along with a debug build of python (if you don't do that you'll get some sort of message about missing information, I can't remember). I'm leaving a comment so that I come back to this eventually.

For the debug python there was a bit of a mess with dealign with disallowedReferences, but I haven't spent time to figure out how to clean up what I have.
