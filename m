From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Sat, 06 Jan 2018 18:47:36 +0000
Message-ID: <33479.c355767008@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-355767008
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

Hmm...

Here's my best explanation/'guess' as to what's happening:

* `opera` uses `RUNPATH` not `RPATH`, as reported by `readelf -d`.
* `libstdc++.so.6` is not in `NEEDED`, presumably it's a transitive dependency
* `RUNPATH` is not used for resolving dependencies of things like plugins or transitive dependencies

@TerkiKerel 
If you could try running it with `LD_DEBUG=libs` (like so: `$ LD_DEBUG=libs opera`) and post the output that would  help confirm (or deny, and probably point to whatever else is wrong).  I'll poke at this a bit more in the meantime...

Opera is chrome-like and so I looked at what we do for chrome, and there we don't only patchelf the binaries but also create a wrapper that sets a number of things but most relevant to this is that it sets `LD_LIBRARY_PATH`.  This would explain why that might work when opera doesn't, which I bet is the case.

So!

Solutions I see:

### Idea 1: Use `--force-rpath` in the `patchelf` invocations

This is an easy change, assuming it works and solves your problem.

### Idea 2: Port over wrapper bits from Chrome expression, possibly other fixups too

This probably should only be done by someone confident in understanding the structure of Opera and internals, which unfortunately is not me.

Depending on how "chrome-like" Opera is, it might make sense to refactor things a bit and treat Opera like another chrome variant? Not sure.
