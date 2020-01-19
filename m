From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sun, 19 Jan 2020 18:24:46 +0000
Message-ID: <77834.c576031803@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-576031803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you can still set

```
hardware.opengl.enable = true;
hardware.opengl.extraPackages = [ ... ];
```

on a headless system, which will fill `/run/opengl-driver(-32)/lib`, and once you apply the same fixes as done in `blender` or `mpv`, `ffpmeg` will work.

But please test, and file a PR if it works :-)
