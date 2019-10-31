From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: 2.0.2 -> 2.0.6
Date: Thu, 31 Oct 2019 08:53:09 +0000
Message-ID: <72342.c548271217@nixpkgs.nixlore.dev>
In-Reply-To: <72342@nixpkgs.nixlore.dev>
References: <72342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72342#issuecomment-548271217
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No.
* ~~I haven't seen any harm come of the problem described in https://bugzilla.opensuse.org/show_bug.cgi?id=1065270 other than the test case posted to that bug.  The issue that caused nixpkgs to revert itstool from 2.0.4 to 2.0.2 is resolved just as well by bumping to 2.0.6, which is a much cleaner fix than patching a different, much more widely used library to resolve a problem in itstool.~~ (edit: `gnumeric` is broken too)
* No attempt by any party has been made to upstream that patch.  That openSUSE bug was incorrectly marked a duplicate of another, only slightly related bug, which probably forestalled any attempt to push it upstream from there.
* https://bugzilla.gnome.org/show_bug.cgi?id=789714 notes that there are several other UTF-8 problems not addressed in that patch.
* Most of all: That patch calls `PyErr_Clear()` in an error-handling channel.  That seems potentially problematic to me.  I don't know this code well enough to evaluate the comment claiming that this is a benign thing to do, and digging in to find out would overflow my yak-shaving stack.

This change in `pkgs/development/libraries/libxml2/default.nix` applies that patch, but I don't feel comfortable authoring and proposing a git commit that does this:
```
+  patches = [ (fetchurl {
+    url = "https://bugzilla.opensuse.org/attachment.cgi?id=746044";
+    sha256 = "37eb81a8ec6929eed1514e891bff2dd05b450bcf0c712153880c485b7366c17c";
+  }) ];
```

(edit: c0cecd0e6007382ff6c64d3d47a947895bc36ff6 below proposes this patch without the `PyErr_Clear()` and with an explanation of why a band-aid is appropriate rather than trying for a proper fix.)
