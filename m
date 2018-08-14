From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade to Ceph 13
Date: Tue, 14 Aug 2018 08:44:48 +0000
Message-ID: <42830.c412799668@nixpkgs.nixlore.dev>
In-Reply-To: <42830@nixpkgs.nixlore.dev>
References: <42830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42830#issuecomment-412799668
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress on this. Took your patches onto the existing package, couldn't figure out how do debug yours with `nix-shell` on account of the python wrapping. More features are enabled, SPDK and the dashboard are building.

Remaining work:
* ~~The dashboard is enablable but doesn't seem to start.~~
* The build process downloads all manner of things (including a copy of node) and breaks the sandbox. Reproducibility.

https://github.com/krav/nixpkgs/commit/8e37828d031d55075fdb5e062a8ac846ff7bc5cf

See rest of branch for new rocksdb and module changes.
