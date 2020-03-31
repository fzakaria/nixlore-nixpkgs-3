From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Tue, 31 Mar 2020 02:12:14 +0000
Message-ID: <83111.c606355668@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-606355668
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to optimize the Caddy patch to avoid syscalls unless necessary (guarding `filepath.Abs` and `filepath.EvalSymlinks`), as well as increase correctness by addressing the corner case mentioned in https://github.com/NixOS/nixpkgs/pull/76697#issuecomment-569687912.

Microbenchmark with [`h2load(1)`](https://nghttp2.org/documentation/h2load.1.html) running `caddy file-server ... -root /nix/store/cksvzjk11hhkshhfd3y9xbgjnpi3zvhl-root`:

```
nixpkgs:       finished in 4.53s, 22053.46 req/s, 26.97MB/s
initial patch: finished in 4.85s, 20615.56 req/s, 25.19MB/s
current patch: finished in 4.50s, 22209.55 req/s, 27.14MB/s
```

As you can see, I have managed to increase the performance of a web server in the course of making it perform more operations, and am therefore a wizard.

I didn't backport the correctness fix over to the H2O patch because it doesn't have the relevant amenities like a usable hash function and also I don't trust myself to write safe C code of more than a handful of lines.

@GrahamcOfBorg test h2o-etag caddy2-etag
