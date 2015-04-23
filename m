From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex cannot build with the latest haskellNG + 7.10
Date: Thu, 23 Apr 2015 19:10:08 +0000
Message-ID: <7527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7527
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti With the latest master (465a8c6), and on Darwin (though I don't see any Darwin-specific issues), `git-annex` is unable to build due to failures in the following dependencies:

```
haskell-gnutls-0.1.5.drv
haskell-gsasl-0.3.5.drv
haskell-network-protocol-xmpp-0.4.6.drv
haskell-edit-distance-0.2.1.2.drv
haskell-feed-0.3.9.2.drv
haskell-DAV-1.0.3.drv
haskell-bencode-0.5.0.1.drv
haskell-torrent-10000.0.0.drv
```

My build log is here: https://gist.github.com/jwiegley/1062e9e550fceb5a1d19

In general, `git-annex` is an excellent litmus test, because it pulls in so many other packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7527
