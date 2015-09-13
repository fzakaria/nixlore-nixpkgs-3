From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 17:25:56 +0000
Message-ID: <9840.c139897295@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139897295
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I understand now. The modified RPATH of libGL doesn't affect the search path for libX11, because it's not a direct dependency; it's only a dependency of libXext, which we have not modified. Let's try adding an explicit dependency on libX11 to libGL:

```
patchelf --add-needed libX11.so.6 libGL.so.1
```

If that doesn't work, we'll likely need to add a patchelf'd version of libXext.
