From: "geoffmacintosh" <geoffmacintosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-transcoding: init at 0.25.2
Date: Wed, 03 Jun 2020 02:09:40 +0000
Message-ID: <69102.c637910431@nixpkgs.nixlore.dev>
In-Reply-To: <69102@nixpkgs.nixlore.dev>
References: <69102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69102#issuecomment-637910431
X-GitHub-Login: geoffmacintosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to just remove the numactl requirement when building on macOS? As best I can tell, it's not needed on macOS. I've run through the build requirements and working on building Handbrake right now, and it's not listed in the build requirements, nor does it seem to (so far) actually be needed. [The build requirements are](https://handbrake.fr/docs/en/1.3.0/developer/build-mac.html)

- Xcode and friends
- Python 3
- autoconf 2.69 or later
- automake 1.15 or later
- cmake 3.1.0 or later
- libtool 2.4.6 or later
- meson 0.47.0 or later
- nasm 2.13 or later
- ninja 1.8.0 or later
- pkg-config 0.29.0 or later

And searching through the GitHub repo uncovers such things as:

```
  # NUMA is linux only and only needed with x265
    options.enable_numa       = (IfHost(options.enable_numa, '*-*-linux*',
                                        none=False).value
                                 and options.enable_x265)
```

```
   option(ENABLE_LIBNUMA "Enable libnuma usage (Linux only)" ON)
```

Assuming it builds for me without numactl, I guess the next step would be to update the Handbrake build to avoid it on macOS?
