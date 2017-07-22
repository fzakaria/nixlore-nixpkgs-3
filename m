From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading spotify to 1.0.59 causes segfault
Date: Sat, 22 Jul 2017 13:59:45 +0000
Message-ID: <27560.c317185493@nixpkgs.nixlore.dev>
In-Reply-To: <27560@nixpkgs.nixlore.dev>
References: <27560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27560#issuecomment-317185493
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching the rpath of libcef also appears to fix the issue:

```
      patchelf \
        --set-rpath $rpath $out/share/spotify/libcef.so
```

EDIT: it doesn't. I accidently reverted to an older version of spotify.
