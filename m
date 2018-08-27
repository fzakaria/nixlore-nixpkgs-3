From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex: lost support for s3 remotes
Date: Mon, 27 Aug 2018 21:18:17 +0000
Message-ID: <45686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45686
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expected git-annex to support S3 remotes out of the box, but it does not:

```
$ git annex version
git-annex version: 6.20180807
build flags: Assistant Pairing WebDAV Inotify DBus DesktopNotify ConcurrentOutput TorrentParser MagicMime Feeds Testsuite                                
dependency versions: bloomfilter-2.0.1.0 cryptonite-0.25 DAV-1.3.2 feed-1.0.0.0 ghc-8.4.3 http-client-0.5.13.1 persistent-sqlite-2.8.1.2 torrent-10000.1.1 uuid-1.3.13
key/value backends: SHA256E SHA256 SHA512E SHA512 SHA224E SHA224 SHA384E SHA384 SHA3_256E SHA3_256 SHA3_512E SHA3_512 SHA3_224E SHA3_224 SHA3_384E SHA3_384 SKEIN256E SKEIN256 SKEIN512E SKEIN512 BLAKE2B256E BLAKE2B256 BLAKE2B512E BLAKE2B512 BLAKE2B160E BLAKE2B160 BLAKE2B224E BLAKE2B224 BLAKE2B384E BLAKE2B384 BLAKE2S256E BLAKE2S256 BLAKE2S160E BLAKE2S160 BLAKE2S224E BLAKE2S224 BLAKE2SP256E BLAKE2SP256 BLAKE2SP224E BLAKE2SP224 SHA1E SHA1 MD5E MD5 WORM URL     
remote types: git gcrypt p2p bup directory rsync web bittorrent webdav adb tahoe glacier ddar hook external                                              
operating system: linux x86_64
supported repository versions: 3 5 6
upgrade supported from repository versions: 0 1 2 3 4 5
```

I have not figured out the Haskell build system sufficiently to produce a PR, I'm afraid. But there should simply be an `s3` flag as mentioned on a [similar Homebrew issue](
https://github.com/Homebrew/legacy-homebrew/issues/47737).

*edit* The [Hackage page for git-annex](https://hackage.haskell.org/package/git-annex) says the flag is enabled by default, so I'm not sure what is going on here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45686
