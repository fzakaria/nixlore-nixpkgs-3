From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-disk-image: use faketime to get a consistent timestamp
Date: Fri, 10 Nov 2017 05:21:51 +0000
Message-ID: <31469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31469
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting https://github.com/NixOS/nixpkgs/commit/f5b3f2c5a7f2b51e80ac32fb47fd1d7d3e475ad1 to 17.09 because it breaks images built on the release.

I've built images with the new code and tested that they boot, and I've checked that the timestamps in the image are indeed 1. No automated tests for that yet, but maybe someday.

Note that this makes the image generation script noisier for reasons I don't understand yet and couldn't suppress easily.

@edolstra this is the commit I asked you to wait for before you made a new batch of AMIs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31469
base-commit: 0c5a587eeba5302ff87e494baefd2f14f4e19bee
