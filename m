From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get representatives for NixOS assigned to the OSS-Security "distros" mailing list
Date: Wed, 20 Apr 2016 20:13:22 +0000
Message-ID: <14819.c212584534@nixpkgs.nixlore.dev>
In-Reply-To: <14819@nixpkgs.nixlore.dev>
References: <14819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14819#issuecomment-212584534
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, the volume on _distros_ is small and the vulnerability reports usually come with ready-to-apply fixes attached. If we'd care only about `master`, then handling those issue would be almost no effort: you'd simply apply the patches (or update the package to the new version) and set off some kind of `at` job to push the update to Nixpkgs at the coordinated release date. Things become more interesting (and more effort) only when it comes to fixing older versions of the package which might still be in use in previous release branches since upstream may not provide a patch for a package version other than the latest one. In that case, you'll have to back-port the patch to the older code base -- or update the version in the release branch. That might be tricky. On such occasions, it's probably a good idea to involve someone else who has the necessary expertise. Anyhow, NixOS has no LTS branches where 3+ year old core packages are still in active use, so in our case dealing with such issues will be very straightfoward almost all of the time.

IMHO, the biggest problem is how to prepare binary packages to release on the CRD without revealing any details about the update beforehand.
