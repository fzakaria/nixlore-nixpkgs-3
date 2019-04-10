From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrentRasterbar: 1.1.11 -> 1.2.0
Date: Wed, 10 Apr 2019 01:49:18 +0000
Message-ID: <54179.c481501926@nixpkgs.nixlore.dev>
In-Reply-To: <54179@nixpkgs.nixlore.dev>
References: <54179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54179#issuecomment-481501926
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom

I tested out three of the major reverse dependencies of this library on x86_64-linux: Deluge, qBittorrent, and Tribler.

Deluge builds but does not run with this version of the library because it still uses the session_settings API that was removed in this release of the library and was previously deprecated. It looks like the in-development 2.0 version of Deluge will fix this in the future though.

qBittorrent does not build because the `base/bittorrent/infohash.h` file in the sources was incorrectly just including `libtorrent/sha1_hash.hpp` which used to include `libtorrent/hex.hpp` which has the `to_hex` and `from_hex` function that it makes use of, and was removed from `libtorrent/sha1_hash.hpp` in 1.2.0. It should have been including `libtorrent/hex.hpp` directly. There is a pull request open in the qBittorrent project to update the project sources to fully work with libtorrent 1.2.0 though: https://github.com/qbittorrent/qBittorrent/pull/9704

Tribler builds but does not run due to it using the `libtorrent.create_metadata_plugin` python attribute which appears to have been renamed to `libtorrent.create_ut_metadata_plugin` in 1.2.0. This has been fixed on the `devel` branch of the Tribler GitHub repo and they have a pull request open for remaining fixes needed to support libtorrent 1.2.0 though, so it's likely we'll see a new release with support for this version of the library soon: https://github.com/Tribler/tribler/pull/4396

All in all, I feel safe saying that NixOS is not ready for libtorrent 1.2.0 yet unless we want to have a separate 1.1.X version of the package for these packages to use.
