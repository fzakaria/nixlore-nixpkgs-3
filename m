From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] at-spi2-atk, at-spi2-core, clutter-gtk, fribidi: updates, build with meson, adding updareScript
Date: Fri, 01 Jun 2018 20:49:42 +0000
Message-ID: <41365.c394005200@nixpkgs.nixlore.dev>
In-Reply-To: <41365@nixpkgs.nixlore.dev>
References: <41365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41365#issuecomment-394005200
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mesonFlags = [ "-Ddocs=false" ];` does not work:
```
checking for references to /build in /nix/store/6dmhgimanfkwa6bsmklcrhg8bz4ksb8f-fribidi-1.0.3...
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
builder for '/nix/store/wk0m4b3i7n07kmg8gg6278m9ynd532zg-fribidi-1.0.3.drv' failed to produce output path '/nix/store/agpvl0lqg9kphgh4mdbccrb8zj8aa0j4-fribidi-1.0.3-devdoc'
error: build of '/nix/store/wk0m4b3i7n07kmg8gg6278m9ynd532zg-fribidi-1.0.3.drv' failed
```
