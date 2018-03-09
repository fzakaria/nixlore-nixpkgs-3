From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nix: Replace busybox-sandbox-shell with Bash
Date: Fri, 09 Mar 2018 18:58:09 +0000
Message-ID: <36669.c371912383@nixpkgs.nixlore.dev>
In-Reply-To: <36669@nixpkgs.nixlore.dev>
References: <36669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36669#issuecomment-371912383
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is going to be a `/bin/sh` it needs to be as POSIX-compliant as we can make it-- for the sake of "purity"... even if that's an iterative process that breaks things along the way.  I have no idea how close our busybox shell is to that goal, or how close this replacement is.  But for example I don't think we want to promise /bin/sh is a particular bash version or something.

Are there any known problems with our current `/bin/sh`? AFAIK all problems these days are from folks using machines/builders with a copy of Nix that didn't have the `/bin/sh` fixes.

This PR doesn't make migration pains go away, but I believe is intended to prevent/limit such pain in the future should we find something lacking in /bin/sh.

---------------

Regarding static linking bash, two quick thoughts:
* Patch here fixes static linking w/o bash-malloc: https://lists.gnu.org/archive/html/bug-bash/2016-10/msg00006.html (I've used this myself quite a bit, although note it does require an autoreconfHook or so)
* How about...using musl?! :grin:

--------------

Bash config:
* IIRC bash has some sort of "--be-more-posix" flag? Just checked, yep it's `--enable-strict-posix-default`. Don't have experience with it but at least sounds like something we want :).
* `--enable-minimal-config a minimal sh-like configuration` seems interesting
* IMHO consider also disabling the heck out of bash's `dlopen`-to-provide-new-builtins functionality.  Adding these to your configureFlags are a start IIRC:
```nix
      "ac_cv_func_dlopen=no"
      "ac_cv_func_dlclose=no"
      "ac_cv_func_dlsym=no"
```


-----------------
I'm sorry about the busybox-specific attribute name, I **did** comment about it in my PR :innocent: although I didn't come up with a better one :).
The idea behind putting that in nixpkgs was to make it such that building nixpkgs with a Nix built from that Nixpkgs will work.  There is a bit of a bootstrap problem but I don't think that will be a problem in practice. AFAICT all recent problems have been due to violations of this, and perhaps fixing that should be the priority instead?
