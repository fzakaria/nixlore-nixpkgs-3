From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel can't find ar
Date: Thu, 05 Apr 2018 16:07:50 +0000
Message-ID: <38471.c378989472@nixpkgs.nixlore.dev>
In-Reply-To: <38471@nixpkgs.nixlore.dev>
References: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-378989472
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one needs a patch:

```
src/main/tools/process-wrapper-legacy.cc
```

You can replace it with `$AR` that is available in stdenv by using `substituteInPlace`:

```console
$ nix-shell -p hello --command 'echo $AR'
bash: /run/user/1000/env-vars: cannot overwrite existing file
ar
```
