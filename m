From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document the fact that ~/.ghc contents may interfere with GHC as installled by Nix
Date: Sun, 19 Jul 2015 22:16:09 +0000
Message-ID: <8888.c122710663@nixpkgs.nixlore.dev>
In-Reply-To: <8888@nixpkgs.nixlore.dev>
References: <8888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8888#issuecomment-122710663
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I thought maybe it'd be something in my user profile (I have some GHC/Haskell stuff installed with nix-env too), but even with `nix-shell --pure` I still get

```
Prelude Text.Regex.Posix> "my left foot" =~ "foo" :: Bool
can't load .so/.DLL for: libHSmtl-2.2.1-6HevPxzlSPX058IyhMPnF5.so (libHSmtl-2.2.1-6HevPxzlSPX058IyhMPnF5.so: cannot open shared object file: No such file or directory)
```

@peti: Any idea what more I can dig up from my system to figure out what's wrong?
