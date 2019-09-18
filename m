From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Wed, 18 Sep 2019 22:22:34 +0000
Message-ID: <68135.c532889690@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-532889690
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid the module hash computation with go 1.13 is non-deterministic.
E.g. consider `conftest`:
Intially I got `0l44840x0dxa4j8ghzdjbpf1ckf9mssaxx4r3mb9y1d34pksdmnf` (https://github.com/NixOS/nixpkgs/commit/186e57525771e251e6389304a05c2a09171d47c4#diff-350e2f990b84dd24d5f9316a05eb9063R11) `modSha256` and successfully built it with `go 1.13`

Then after https://github.com/NixOS/nixpkgs/pull/68438#issuecomment-530458347 (I assume @Mic92 was using go 1.12?) I changed the hash and PR got merged.

Now the specified `modSha256` corresponds to a different hash than `go 1.13` expects, hence https://github.com/NixOS/nixpkgs/pull/68135/commits/f8338933138801bbffe58439d8bcef61357c2855. On `go 1.13` trying to build the package with the modules from `go 1.12`(the cached modules) result in:
```
build github.com/instrumenta/conftest/cmd: cannot load github.com/googleapis/gax-go/v2: github.com/googleapis/gax-go@v2.0.0+incompatible: reading file:///nix/store/4ykyhkif3vaxfw66bmc4mgxvvm24p82s-conftest-0.12.0-go-modules/github.com/googleapis/gax-go/@v/v2.0.0+incompatible.zip: Not Found
```

So now regenerating the module hash on `go 1.13` I get different hashes every time I try to regenerate it(and build on `go 1.13` succeeds with each of them):
- `1kv5lhxpgacb7fv4zsx0j32ksv0v80xj6iabr5hps44zb69dn31s`
- `023j34yjgp3asysrjbls86nvhf51d1n86ll3db493rsivlcm0m5q`
- `0v4nl1p346kp0byq1g5xdlphpra2cp08r4ainzq892dj0g0dv09r`

Any idea what could be causing the non-determinism?
cc @kalbasit @Mic92
