From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 17:55:37 +0000
Message-ID: <35885.c368967647@nixpkgs.nixlore.dev>
In-Reply-To: <35885@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#issuecomment-368967647
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix why-depends nixpkgs.mpv nixpkgs.xlibs.libpciaccess
/nix/store/a3q5xswgl6d6h15cpikd1idg5d4iigb0-mpv-0.27.0
╚═══bin/.mpv-wrapped: …3fqrnl-lua-5.1.5/lib:/nix/store/5kcbn5i5pmarmppz843xcm7y2473ahk5-libdrm-2.4.89/lib:/nix/store/8b…
    => /nix/store/5kcbn5i5pmarmppz843xcm7y2473ahk5-libdrm-2.4.89
    ╚═══lib/libdrm_intel.la: …/lib/libdrm.la -lm -L/nix/store/dwxlz0w9hr614g1p5xfc8bxhc8vc3i0h-libpciaccess-0.14/lib /nix/stor…
        => /nix/store/dwxlz0w9hr614g1p5xfc8bxhc8vc3i0h-libpciaccess-0.14
```
