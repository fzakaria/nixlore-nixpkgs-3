From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroshare: 0.6.2 -> 0.6.4
Date: Fri, 04 Oct 2019 00:26:29 +0000
Message-ID: <54213.c538179577@nixpkgs.nixlore.dev>
In-Reply-To: <54213@nixpkgs.nixlore.dev>
References: <54213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54213#issuecomment-538179577
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So upstream is fixed, but the fixes have not yet made it into a release.  Also, this PR started as a version bump to 0.6.4, but 0.6.5 was released in the mean time (before the libupnp fixes).

Options from here:
1. Leave retroshare broken until 0.6.6 is released.  :(
2. Use these patches against 0.6.4 to get 0.6.4 instead of 0.6.5.  :(
3. Pick a retroshare git revision between releases, like 16115aaf4ae0 (when the libupnp fixes were merged) or whatever's the tip of master today.  These will have had less testing than proper released versions, which may frustrate other users on the network if the version we pick sends them malformed or unexpected data.  :(
4. Rebase upstream's libupnp fix patches to 0.6.5 and duplicate them here until 0.6.6 is released.
5. Rebase upstream's libupnp fix patches to 0.6.5, ask upstream to accept them on a 0.6.5 release branch, and reference that branch here.  Upstream has a bunch of other old branches, so maybe that's normal for them.
