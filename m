From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] transmission_4-qt: skip gui tests on darwin
Date: Fri, 01 Jan 2027 18:58:07 +0000
Message-ID: <609996.c8288503452@nixpkgs.nixlore.dev>
In-Reply-To: <609996@nixpkgs.nixlore.dev>
References: <609996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609996#issuecomment-8288503452
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 609996`
Commit: `d2cfeb7963ac8c3a38b2a22dca1a220b3e2d8180`

---
### `x86_64-linux`

  ✅ 5 packages built:

- libtransmission_4
- transmission_4
- fragments
- transmission_4-qt
- transmission_4-gtk

---
### `aarch64-linux`

  ✅ 5 packages built:

- fragments
- transmission_4
- transmission_4-gtk
- libtransmission_4
- transmission_4-qt

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- transmission_4-qt

  ✅ 3 packages built:

- libtransmission_4
- transmission_4
- transmission_4-mac

---

transmission_4-qt
<pre>The following tests did not run:
	187 - LT.IPCacheTest.globalSourceIPv4 (Skipped)
	188 - LT.IPCacheTest.globalSourceIPv6 (Skipped)
	191 - LT.LpdTest.CanAnnounceAndRead (Disabled)
	192 - LT.LpdTest.canMultiAnnounce (Disabled)
	193 - LT.LpdTest.DoesNotReannounceTooSoon (Disabled)
	344 - LT.RpcTest.wellFormedFreeSpace (Disabled)
	345 - LT.RpcTest.wellFormedLegacyFreeSpace (Disabled)
	424 - LT.TimerTest.restartWithDifferentInterval (Disabled)
	425 - LT.TimerTest.restartWithSameInterval (Disabled)
	426 - LT.TimerTest.repeatingThenSingleShot (Disabled)
	427 - LT.TimerTest.singleShotStop (Disabled)
	459 - LT.TorrentMetainfoTest.utf8Test (Skipped)
	599 - LT.WatchDir/WatchDirTest.retry/1-byte object &lt;00&gt; (Disabled)
	600 - LT.WatchDir/WatchDirTest.retry/1-byte object &lt;01&gt; (Disabled)

The following tests FAILED:
	660 - QT.filterbar (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:94: test] Error 8</pre>
