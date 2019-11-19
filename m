From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: fix compilation with libgif 5.2
Date: Tue, 19 Nov 2019 20:48:21 +0000
Message-ID: <73040.c555706257@nixpkgs.nixlore.dev>
In-Reply-To: <73040@nixpkgs.nixlore.dev>
References: <73040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73040#issuecomment-555706257
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get the same hash as @marius851000. This is pretty strange.

@rnhmjoj: With `nix-prefetch-url` or actually running it through fetchpatch? See my remark above regarding `nix-prefetch-url` - its a common pitfall with `fetchpatch`;
```
> nix repl '<nixpkgs>'

nix-repl> :b fetchpatch { url = "https://savannah.gnu.org/patch/download.php?file_id=47859"; sha256 = lib.fakeSha256; }
hash mismatch in fixed-output derivation '/nix/store/0av5md9blfybkbb6czsv84kd4rmfhn24-download.php?file_id=47859':
  wanted: sha256:0000000000000000000000000000000000000000000000000000
  got:    sha256:0aimayzgi5065gkcfcr8d5lkd9c0471q7dqmln42hjzq847n6d5y
[0 built (1 failed), 1 copied (0.2 MiB), 0.1 MiB DL]
error: build of '/nix/store/p1nl81nks7943yyr2m61q4kkkcw6g090-download.php?file_id=47859.drv' failed
```
While with nix-prefetch-url, I get the hash you are expecting - but as outlined, this is the hash _before_ fetchpatch applies its normalizations, but it will still work for you, because nix-prefetch-url adds it to the local store and then fetchpatch never even gets executed;
```
>  nix-prefetch-url "https://savannah.gnu.org/patch/download.php?file_id=47859"                                                                                 master [ad8c1703ec5] untracked
[0.0 MiB DL]
path is '/nix/store/zib4ckh512pm5366ab0zg0q2ggp0wc7q-download.php?file_id=47859'
1bwi50qr7wlf8dm3bf7clnly0l69v3nk8gh9h8pdlnhsb52d311j
```
(Edit: added nix-prefetch-url paste, for clarification)
