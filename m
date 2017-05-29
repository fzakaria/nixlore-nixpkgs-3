From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Mon, 29 May 2017 13:04:58 +0000
Message-ID: <26201.c304656713@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304656713
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate the work you've done, but my own, parallel investigation leads me to believe this is a symptom of a deeper failure.  I say this because it seems to me that those files should all have had their RPATH entries cleaned already. Looking at the output of the build:

Given a build that errors out with:
```
[q[pchecking for references to /tmp/nix-build-calibre-2.84.0.drv-0 in /nix/store/660jkyw5nx05pdlb2jipplahrsdsyzkh-calibre-2.84.0...
RPATH of binary /nix/store/660jkyw5nx05pdlb2jipplahrsdsyzkh-calibre-2.84.0/lib/calibre/calibre/plugins/libheadless.so contains a forbidden reference to /tmp/nix-build-calibre-2.84.0.drv-0
```
If you search for libheadless.so elsewhere in the build log, you should find:
```
[q[ppost-installation fixup
[pshrinking RPATHs of ELF executables and libraries in /nix/store/660jkyw5nx05pdlb2jipplahrsdsyzkh-calibre-2.84.0
shrinking /nix/store/660jkyw5nx05pdlb2jipplahrsdsyzkh-calibre-2.84.0/lib/calibre/calibre/plugins/libheadless.so
```
That is, supposedly their RPATH entries have already been scrubbed.

So it seems to me that the right answer is, instead of adding special-cased code to the build for this particular package, to figure out why that first pass isn't being effective?
