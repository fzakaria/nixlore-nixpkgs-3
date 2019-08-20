From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 0.10.1 -> 0.12.0
Date: Tue, 20 Aug 2019 21:38:13 +0000
Message-ID: <66947.r277436115@nixpkgs.nixlore.dev>
In-Reply-To: <66947@nixpkgs.nixlore.dev>
References: <66947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66947#pullrequestreview-277436115
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build on macOS, It needs the `Security` framework now.
```
builder for '/nix/store/nmfi9qzqg6acrkfkcmvfwjcb6kxcggw7-starship-0.12.0-vendor.drv' failed with exit code 1; last 10 log lines:
    Referenced from: /nix/store/2bbgqwpafjv7pzfa0027wkqp9k56s60a-cargo-1.36.0/bin/.cargo-wrapped
    Reason: no suitable image found.  Did find:
  	/System/Library/Frameworks/Security.framework/Versions/A/Security: file system sandbox blocked stat()
  	/System/Library/Frameworks/Security.framework/Versions/A/Security: file system sandbox blocked stat()
  Traceback (most recent call last):
    File "/nix/store/84c6nr9wqk77wlasa0nyxjnp2nj5bxd4-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
      main()
    File "/nix/store/84c6nr9wqk77wlasa0nyxjnp2nj5bxd4-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
      assert list(data.keys()) == ["source"]
  AssertionError
cannot build derivation '/nix/store/vsr8ha88ggagv5f7y34pvl1afsw1vnrl-starship-0.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a654z46clgvl76msiyh009pn41w8g4fm-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 132 copied (1645.9 MiB), 373.2 MiB DL]
error: build of '/nix/store/a654z46clgvl76msiyh009pn41w8g4fm-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/66947
1 package failed to build:
starship
```
