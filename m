From: "amatos" <amatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapp: 1.0.2 -> 1.2.1
Date: Sat, 26 Dec 2026 18:02:33 +0000
Message-ID: <606243.c8099676462@nixpkgs.nixlore.dev>
In-Reply-To: <606243@nixpkgs.nixlore.dev>
References: <606243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606243#issuecomment-8099676462
X-GitHub-Login: amatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226180233.r_w97GvCS_UT2SC5niKE5M17aimIGf7w7QvI9qmRVOM@z>

> Seems like some test cant find CA certificates and fail because of that. I am a bit confused why this is only happening to me. Did you run `nixpkgs-review` on `aarch64-darwin`, `x86_64-linux` or both?

I ran nixpkgs-review on `aarch64-darwin` only.  My apologies -- I didn't think to run it on both.  I mistakenly checked the flag that it had build on `x86_64-linux`.  Without the `cacert` import and without
```
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cacert
+  ];
```
I get the same error when I tried to build on linux just now.  It works when I add your cacert changes, though.

I've submitted an amended squash commit to the PR with your additions.

Again, my apologies.
