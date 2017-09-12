From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib, treewide: Add `*Platform.extensions` and use it where possible
Date: Tue, 12 Sep 2017 20:25:12 +0000
Message-ID: <29282.c328974013@nixpkgs.nixlore.dev>
In-Reply-To: <29282@nixpkgs.nixlore.dev>
References: <29282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29282#issuecomment-328974013
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 pointed out I had to change the use sites, because my variable includes the dot (for symmetry with `""` vs `".exe"`). I took the time to inline some of the old per-package let bindings too.

```fish
grep '\.\$' (git grep -l 'stdenv.hostPlatform.extensions.sharedLibrary')
```
says we're all OK now.
