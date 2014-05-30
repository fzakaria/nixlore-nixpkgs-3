From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: update to 0.28
Date: Fri, 30 May 2014 12:14:32 +0000
Message-ID: <2769.c44644203@nixpkgs.nixlore.dev>
In-Reply-To: <2769@nixpkgs.nixlore.dev>
References: <2769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2769#issuecomment-44644203
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkg-config shout --cflags`:

```
Package ogg was not found in the pkg-config search path.
Perhaps you should add the directory containing `ogg.pc'
to the PKG_CONFIG_PATH environment variable
Package 'ogg', required by 'Shout', not found
```

However this also happens with pkg-config 0.23.
Shout has:

```
Requires: ogg, vorbis, theora, speex
```

However, e.g. theora is missing from the PKG_CONFIG_PATH. Shouldn't those be added by the pkgconfig setup hook?

So, nix-shell -p libshout pkgconfig can't find ogg, while nix-shell -A mpd can't find theora. This is both with pkgconfig 0.23 and 0.28.
It's like the pkgconfig setup hook is not adding them to the PKG_CONFIG_PATH.

Also why $buildInputs is empty in the nix-shell?
