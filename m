From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwt_ppx: fix dependency propagation
Date: Fri, 15 Nov 2019 23:13:56 +0000
Message-ID: <73401.c554565526@nixpkgs.nixlore.dev>
In-Reply-To: <73401@nixpkgs.nixlore.dev>
References: <73401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73401#issuecomment-554565526
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the same vein, I've just added `cryptokit` as a dependency (after removing `base` and `stdio`) and now I get this failure:
```
/nix/store/q354712mnkw3ky8b5crj7ir7dyv29ylj-binutils-2.31.1/bin/ld: cannot find -lz
collect2: error: ld returned 1 exit status
File "caml_startup", line 1:
Error: Error during linking
```
It seems the `zlib` dependency is needed by `cryptokit` itself (as my project doesn't use `zlib` directly). Should I make another PR to propagate this dependency?

It's strange that other packages that use `cryptokit` (such as `ocsigen-server`) don't have this problem. Perhaps `zlib` is being propagated for them from some other dependency?

For example, I just noticed that `ocsigen-server` depends on `ocamlzip`, which does propagate `zlib`, so perhaps this is why this problem wasn't noticed before?
