From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pulseaudio: build with meson
Date: Sun, 08 Sep 2019 16:17:51 +0000
Message-ID: <68313.c529217691@nixpkgs.nixlore.dev>
In-Reply-To: <68313@nixpkgs.nixlore.dev>
References: <68313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68313#issuecomment-529217691
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the darwin build is broken with
```
ld: unknown option: -z
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

so it shouldn't use that for darwin.
But it looks like the meson things are assuming ELF
* https://gitlab.freedesktop.org/pulseaudio/pulseaudio/blob/v12.99.3/meson.build#L345

Should I condition it to only add those when it's linux?
