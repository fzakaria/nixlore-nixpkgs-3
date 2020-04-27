From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add J-Link binary package for embedded debugging
Date: Mon, 27 Apr 2020 19:06:46 +0000
Message-ID: <80990.c620175349@nixpkgs.nixlore.dev>
In-Reply-To: <80990@nixpkgs.nixlore.dev>
References: <80990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80990#issuecomment-620175349
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried building this on nixos-unstable but it fails with:

```
searching for dependencies of /nix/store/q7qpcqzzm4i2ls2jhyh10siagi2i7w06-jlink-V662d/JLink/libjlinkarm_x86.so.6.62.4
searching for dependencies of /nix/store/q7qpcqzzm4i2ls2jhyh10siagi2i7w06-jlink-V662d/JLink/libjlinkarm.so.6.62.4
  libudev.so.1 -> not found!
  libstdc++.so.6 -> found: /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/../lib64/libstdc++.so.6
```

Adding `udev` to `buildInputs` fixes it for me though.
