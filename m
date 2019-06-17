From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: Enable FSEvents API on Darwin
Date: Mon, 17 Jun 2019 15:47:24 +0000
Message-ID: <63333.c502740103@nixpkgs.nixlore.dev>
In-Reply-To: <63333@nixpkgs.nixlore.dev>
References: <63333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63333#issuecomment-502740103
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note that a sandboxed build on Mac fails:

```
nix-build -A fswatch --option sandbox true
...
checking for C++ compiler version... configure: error: in `/private/tmp/nix-build-fswatch-1.14.0.drv-0/source':
configure: error: _AX_COMPILER_VERSION_CLANG unknown clang major
See `config.log' for more details
builder for '/nix/store/yas27asmbd4r7pnswpvl9mawpqqwh64g-fswatch-1.14.0.drv' failed with exit code 1
error: build of '/nix/store/yas27asmbd4r7pnswpvl9mawpqqwh64g-fswatch-1.14.0.drv' failed
```
