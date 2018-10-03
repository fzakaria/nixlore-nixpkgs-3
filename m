From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: make it possible / document how to override steamrt dependencies
Date: Wed, 03 Oct 2018 05:13:29 +0000
Message-ID: <32881.c426513878@nixpkgs.nixlore.dev>
In-Reply-To: <32881@nixpkgs.nixlore.dev>
References: <32881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32881#issuecomment-426513878
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so here's a fun issue:

SteamVR requires qt5, and that's not in the runtime. So I add it to extraPkgs and try to run ./vrmonitor:

```
./vrmonitor: /steamrt/amd64/lib/x86_64-linux-gnu/libz.so.1: version `ZLIB_1.2.9' not found (required by /nix/store/ifz527a2bm8bbgc083c80afjd6m393sa-libpng-apng-1.6.34/lib/libpng16.so.16)
```

I thought this was weird... it's looking for libpng16 instead of the runtime version (libpng12). Turns out qt5 was built with libpng16, which tries to pull in zlib 1.2.11 but ends up getting the steam-runtime version (1.2.9).

So it looks like I need to have a custom build of qt5 overriden with libpng12? Tedious. Going to try a pure native build first.
