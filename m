From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sat, 24 Jun 2017 16:46:53 +0000
Message-ID: <24844.c310849878@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-310849878
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for doing it w/o fixup, I think we can replace `-lfoo` with `/path/to/libfoo.so` in the ld wrapper?

Shouldn't be too much trouble since we already have misc support for basically gathering all the "-L" paths and locating each library anyway.

FWIW a quick look into this particular issue leads to these relevant discussions:

[catkin discussion](https://github.com/ros/catkin/issues/694)
[binutils issue about intentionally removing/"fixing" support for `-l:/path/to/libfoo.so`](https://sourceware.org/bugzilla/show_bug.cgi?id=17606)

Doing this with a fixup sounds good to me as well, maybe give both a try?

EDIT: Absolute path for `libc.so` has problems because it's really a script.  Can special-case this, but might happen elsewhere.  IIRC `libc++.so` does this sort of thing, at least optionally.  This suggests a fixup might be easier?

(Err I suppose this "only" happened because I also removed all "-L" switches.)
