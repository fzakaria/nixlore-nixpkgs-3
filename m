From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc and gdb: fix clang build
Date: Wed, 09 Aug 2017 20:26:18 +0000
Message-ID: <28050.c321371660@nixpkgs.nixlore.dev>
In-Reply-To: <28050@nixpkgs.nixlore.dev>
References: <28050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28050#issuecomment-321371660
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is causing problems https://github.com/NixOS/nixpkgs/blob/aca5ba405e95d22a3934e03e947968866d23bdb6/pkgs/build-support/cc-wrapper/default.nix#L195, the old version didn't export anything on darwin https://github.com/NixOS/nixpkgs/blob/0aee847858631b2b5aaef54714b598ce78b31b20/pkgs/build-support/cc-wrapper/default.nix#L162

If you look at `otool -l hello` you can see this.
```
Load command 7
          cmd LC_LOAD_DYLINKER
      cmdsize 40
         name /usr/lib/dyld/usr/lib/dyld (offset 12)
```

EDIT: `LD_DYLD_PATH` is set on release-17.03 and I get a correct binary there.
