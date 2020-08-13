From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 13 Aug 2020 00:50:57 +0000
Message-ID: <78810.c673184016@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-673184016
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest version of Mastodon, 3.2.0, and rebased on Nixpkgs master.  I solved the yarn2nix resolutions problem by adding a patch which moves the single affected dependency from the resolutions section into the dependencies section of `package.json`. This makes the package build and the two NixOS tests for it pass.  I haven't tried to update my instance with it yet.

Since this is the second Mastodon version in a row in which I've needed to patch something, I added a `--patches` option to `update.sh` to make it easier next time.
