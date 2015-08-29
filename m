From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: embed path to mesa (libGL) in Qt mkspecs file
Date: Sat, 29 Aug 2015 20:03:30 +0000
Message-ID: <9524.c136035381@nixpkgs.nixlore.dev>
In-Reply-To: <9524@nixpkgs.nixlore.dev>
References: <9524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9524#issuecomment-136035381
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is proof:

```
$ ldd qt-test1  | grep libGL
    libGL.so.1 => /run/opengl-driver/lib/libGL.so.1 (0x00007fb63685d000)
$ LD_LIBRARY_PATH= ldd qt-test1  | grep libGL
    libGL.so.1 => /nix/store/9d8h9b2fqri290ds5fmi9w68lpkkrslk-mesa-noglu-10.6.5/lib/libGL.so.1 (0x00007fac69591000)
```
