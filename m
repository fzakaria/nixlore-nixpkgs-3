From: "Shkiv" <Shkiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TimescaleDB-0.9.1 fails on NixOS 17.09 with PostgreSQL10
Date: Thu, 05 Apr 2018 15:56:29 +0000
Message-ID: <38469.c378985588@nixpkgs.nixlore.dev>
In-Reply-To: <38469@nixpkgs.nixlore.dev>
References: <38469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38469#issuecomment-378985588
X-GitHub-Login: Shkiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still the same `rm: cannot remove`
steps to prepare patch:
1. touch `fleet/nixpkgs/patch-timescaledb`
2. paste the diff from above
3. Insert
```diff
diff -r e996faf62eaa fleet/nixpkgs/default.nix
--- a/fleet/nixpkgs/default.nix Thu Apr 05 11:59:04 2018 +0000
+++ b/fleet/nixpkgs/default.nix Thu Apr 05 16:05:34 2018 +0000
@@ -26,6 +26,9 @@
       url = "https://github.com/NixOS/nixpkgs/commit/5eed14303630499386c391da8fcb8de887ff2200.patch";
       sha256 = "0frsv3kdlmwgzh3pdayjislqc61jcvycw4hfsckvp8a6njk7q6kd";
     }
+    { meta.description = "TimescaleDB";
+      src = ./patch-timescaledb;
+    }
   ];
```
