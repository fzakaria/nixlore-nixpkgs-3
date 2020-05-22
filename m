From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix launch
Date: Fri, 22 May 2020 21:18:43 +0000
Message-ID: <80005.c632912414@nixpkgs.nixlore.dev>
In-Reply-To: <80005@nixpkgs.nixlore.dev>
References: <80005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80005#issuecomment-632912414
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like @acowley, I have a Logitech C270 and this commit breaks Zoom for me. An overlay restoring the `LD_PRELOAD` of `v4l` fixes it:

```nix
self: super:
{
  zoom-us = super.zoom-us.overrideAttrs (old: rec {
    qtWrapperArgs = ["--prefix LD_PRELOAD : ${self.libv4l}/lib/libv4l/v4l2convert.so"]
      ++ old.qtWrapperArgs;
  });
}
```

Like Anthony says, this is an ugly solution, and I'd like not to have to keep using it for evermore. Is there a better solution, one that will make Zoom work for everybody? Note that the `v4l` preload doesn't break Zoom for Anthony and myself, so maybe not for others either.

Full disclosure: I'm using `nixos-20.03-small` as the channel for my OS and `nixos-unstable-small` for my personal profile.
