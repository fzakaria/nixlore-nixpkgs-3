From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-wlrobs: 20191008 -> 20200111
Date: Sat, 25 Jan 2020 21:04:53 +0000
Message-ID: <77565.c578442957@nixpkgs.nixlore.dev>
In-Reply-To: <77565@nixpkgs.nixlore.dev>
References: <77565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77565#issuecomment-578442957
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

X11 had to be set as a dependency otherwise meson gives the following error:

```
Run-time dependency libobs found: NO

meson.build:5:0: ERROR: Could not generate cargs for libobs:
Package x11 was not found in the pkg-config search path.
Perhaps you should add the directory containing `x11.pc'
to the PKG_CONFIG_PATH environment variable
Package 'x11', required by 'libobs', not found
```

There's probably a better way of doing it (that I don't know of).
