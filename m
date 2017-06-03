From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtags: 2.8-p1 -> 2.10
Date: Sat, 03 Jun 2017 18:54:52 +0000
Message-ID: <26280.c305994443@nixpkgs.nixlore.dev>
In-Reply-To: <26280@nixpkgs.nixlore.dev>
References: <26280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26280#issuecomment-305994443
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/26358 and this I get the same hash everywhere.

```diff
-    sha256 = "0z32yncn3x1pm2l6r349kfwi6mi83vll820kka87agcla64pl1f2";
+    sha256 = "0rv5hz4cfc1adpxvp4j4227nfc0p0yrjdc6l9i32jj11p69a5401";
+    postFetch = ''
+      rm $out/src/rct/tests/testfile_*.txt
+    '';
```
