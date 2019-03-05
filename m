From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] chromium: Add optional vaapi hw video decoding support
Date: Tue, 05 Mar 2019 17:19:58 +0000
Message-ID: <56794.c469770743@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794#issuecomment-469770743
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a build that is built similarly, this is the error I get when I run: `GDK_BACKEND=x11 /nix/store/lxvj286d3iwh975ijczkcqnb9cbzn8gg-chromium-72.0.3626.121/bin/chromium --v=3 --log-level=0 --enable-logging=stderr &> foo.txt` and then search foo.txt for libva/vaapi:

```
[1077:1077:0305/090408.109028:VERBOSE1:va_stubs.cc(637)] dlopen(libva.so.2) failed, dlerror() says:
libva.so.2: cannot open shared object file: No such file or directory
```

`libva` is in `buildInputs`. Maybe Chromium is doing something in `va_stubs.cc` that we need to patch for use on Nix?
