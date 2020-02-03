From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Mon, 03 Feb 2020 17:58:44 +0000
Message-ID: <66528.c581538753@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-581538753
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I'm sorry about my recent non-helping here._

Nitpick: it's a little weird that all edits in `pkgs/development/libraries/glibc/*.patch` files are non-meaningful (files patched in different order, different format diff headers) &ndash; but I suppose it doesn't really matter.

- - -

In any case, we need to finish tarballs.nixos.org ASAP (it would've been better weeks ago or earlier, but here we are).  I originally thought that bootstraps generated from 19.09 should be enough &ndash; that's what I tested [above](https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-549169573) and they still seem to work fine (re-checked x86_64 now; EDIT: also aarch64 and i686, after a while).

Still, I can't see a real reason to avoid generating them from recent unstable channel, especially if you think that's better for some reason (I'm not sure if gcc9 will suffice longer than gcc8).  Well, except that for the old ones I have hashes etc. ready as obtained from cache.nixos.org and thus only simple uploading remains, but that part shouldn't be hard IIRC.

By looking at the commits, we probably "can't" avoid changing all hashes from what's been currently built in the experimental Hydra jobset.  (Though if someone told me the commits they were generated from and no build impurity changed the hashes from what's in cache.nixos.org already...)

Any thoughts about this?
_After that, I'll try "forcing" someone to upload what we've agreed on._
