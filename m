From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Fri, 25 Nov 2022 20:31:24 +0000
Message-ID: <68241.c1327869567@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-1327869567
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be running into the same issue while installing Steam via `programs.steam.enable = true` (pulls in 32-bit nvidia drivers):

```
ninja: error: stat(/nix/store/bay9lzpz2y16j0gh4im01xf93qs2867c-gst-plugins-bad-1.20.3/lib/libgstcodecparsers-1.0.so): Value too large for defined data type
```

Running a 2TiB XFS setup here.

Looks like this might have finally been addressed https://github.com/ninja-build/ninja/pull/2203 which has been merged, but isn't yet part of a released version.
