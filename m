From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [wip] Darwin fixes
Date: Tue, 08 Mar 2016 16:18:16 +0000
Message-ID: <13727.c193845098@nixpkgs.nixlore.dev>
In-Reply-To: <13727@nixpkgs.nixlore.dev>
References: <13727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13727#issuecomment-193845098
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you should update the `meta.platforms` attributes of `gnubg` and `mplayer` to reflect that they are supported on darwin.

When trying to build `mplayer` on mac osx 10.11.3, I get the following error:

```
In file included from input/ar.c:26:
In file included from /nix/store/dfvrzc0p99vp3gx2q7w79iiq14drj851-IOKit-osx-10.10.5/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDLib.h:31:
/nix/store/dfvrzc0p99vp3gx2q7w79iiq14drj851-IOKit-osx-10.10.5/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDDevice.h:315:1: error: expected function body after function declarator
AVAILABLE_MAC_OS_X_VERSION_10_10_AND_LATER;
^
```

I have no clue what that means.
