From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch libarchive locale handling
Date: Sat, 06 Apr 2019 01:37:46 +0000
Message-ID: <58993.c480463739@nixpkgs.nixlore.dev>
In-Reply-To: <58993@nixpkgs.nixlore.dev>
References: <58993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58993#issuecomment-480463739
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's https://github.com/NixOS/nixpkgs/issues/57974 / https://github.com/NixOS/nixpkgs/pull/58009.

So yeah, didn't see that. (Based this off `NixOS/nixpkgs-channels:nixos-unstable`, and been testing on a system following `nixos-18.09`.)

I'm not sure if this is still worth merging, as locales look to be strange and non-obvious. I could see this patch possibly helping with Nix-built binaries ran on other platforms, but I'm not sure?

https://github.com/mpv-player/mpv/blob/d6d6da4711ca1ad20e14386c4b29a955eb32322d/stream/stream_libarchive.c#L245
```c
 mpa->locale = newlocale(LC_ALL_MASK, "C.UTF-8", (locale_t)0);
```

This looks like a runtime dep on locale presence to me, which would still cause issues on other distributions. Would that use case be valuable enough to check this issue on updates until something happens upstream?
