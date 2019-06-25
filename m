From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice needs update
Date: Tue, 25 Jun 2019 14:25:16 +0000
Message-ID: <63736.c505469021@nixpkgs.nixlore.dev>
In-Reply-To: <63736@nixpkgs.nixlore.dev>
References: <63736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63736#issuecomment-505469021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend using `autoPatchelfHook` which does all the patching for you automatically.

Migration path looks like.
1. remove patchelfing in `postFixup`
2. add `autoPatchelfHook` to `nativeBuildInputs`
3. all things in `libPath` should be added to `buildInputs`
Upon building the build might fail because there's missing libs needed
in `buildInputs`.

As for the error
```
error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory"
```

I've had to fix this before by adding `stdenv.cc.cc` or `systemd` to `LD_LIBRARY_PATH` (really not great though).
