From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Mon, 11 Jun 2018 15:26:16 +0000
Message-ID: <29335.c396283609@nixpkgs.nixlore.dev>
In-Reply-To: <29335@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#issuecomment-396283609
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas @aszlig I think this change is breaking `enable_swiftshader = true;` support:

```diff
-cp -v "$buildPath/swiftshader/"*.so "$libExecPath/swiftshader/"
```

It looks like the swiftshader-related `.so` files are only generated when `enable_swiftshader = true;`, that's why you had to remove the `cp` (it defaults to `false`).

But now swiftshader files are never copied, even when they are generated. So headless WebGL in Chromium is broken on NixOS right now.

I have a build running to confirm whether it is as I say.
