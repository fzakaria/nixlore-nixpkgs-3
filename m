From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Mon, 10 Jan 2022 18:52:57 +0000
Message-ID: <84803.c1009242756@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-1009242756
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted by OP, setting `TMPDIR` to `/tmp` fixes the tests.

```diff
       preInstallCheck = lib.optionalString stdenv.isDarwin ''
-        export TMPDIR=$NIX_BUILD_TOP
+        export TMPDIR=/tmp
       ''
```
