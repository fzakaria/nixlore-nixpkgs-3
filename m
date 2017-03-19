From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building with bazel
Date: Sun, 19 Mar 2017 17:12:43 +0000
Message-ID: <24063.c287631346@nixpkgs.nixlore.dev>
In-Reply-To: <24063@nixpkgs.nixlore.dev>
References: <24063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24063#issuecomment-287631346
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with bazel either, but it looks like re2 has support for building with `make` --and in fact that's what [the re2 README](https://github.com/google/re2/blob/f439f24f4038bd97209500aba44c01bfa6890df1/README#L8) suggests using.  I gave it a try and it seems to work here.  As an aside we kinda do build re2 but not individually, it's built as part of bloaty (git submodule).

Anyway, my first attempt to reproduce failed (in that I built it without problem) on 17.03, doing something like:

```
$ nix-shell -p bazel
$ bazel build re2
```

Looking at your error it seems the difference is the missing `ar`--and indeed:

```
$ which ar
/home/will/.nix-profile/bin/ar
```

Trying again with `nix-shell --pure -p bazel` produces the same error you encountered.

Looking at [how we build bazel](https://github.com/NixOS/nixpkgs/blob/1f709ad136ff18b209638372a0b48345cf1f4fa6/pkgs/development/tools/build-managers/bazel/default.nix) it looks like we add `stdenv.cc` to `PATH` which is our gcc-wrapper and contains `cc`/`as`/`ld` but not `ar`.

Sounds like the fix would be to add `ar` to bazel's PATH as well?
