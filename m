From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mythes: Remove spurious dependency on ncurses
Date: Tue, 04 Dec 2018 08:45:23 +0000
Message-ID: <51489.c444018225@nixpkgs.nixlore.dev>
In-Reply-To: <51489@nixpkgs.nixlore.dev>
References: <51489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51489#issuecomment-444018225
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: #51454 was merged because we needed a timely solution to not let LibreOffice break on master and @avnik raised awareness about this and his PR on IRC.

Now, the build-time dep on `ncurses` is avoidable yes, but not "spurious" since the `example` bin built _by default_ along with the lib needs `libtinfo`.
Note that we could define a `checkPhase` to run this bin and test the lib that was built. That's what [Arch package](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/libmythes) does for example (pun not intended).

Or we could move it entirely as you propose. But I don't see much benefit in having to store one more patch inside the tree (we try to fetch patches from external sources as much as possible) and having to autoreconf.
