From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Thu, 30 Apr 2020 10:17:23 +0000
Message-ID: <86212.c621743939@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621743939
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you again for your answers! I've just learned about SRI Hashes thanks to your post. Excuse my ignorance but something doesn't really make sense to me.
Using your example, I got:
```
hash mismatch in fixed-output derivation '/nix/store/yzdbb04wlff6i5r78zfjr5ihb4vf59m7-old-nixpkgs':
  wanted: sha256:1fhwfqg54mmhp9k7zadlvl9a3v6qdnrr95rlbdlxrvc1x5q7hbyh
  got:    sha256:18yshdnzjh2azaff5k5rmvc44w2x59abk5wc9gwmrypg708qdn2w
```

So I tried playing a bit with the hashes and found the following commit: https://github.com/NixOS/nix/commit/6024dc1d97212130c19d3ff5ce6b1d102837eee6

According to it:
> SRI hashes (w3.org/TR/SRI) combine the hash algorithm and
a base-64 hash.

The following example is given: `5d22dad058d5c800d65a115f919da22938c50dd6ba98c5e3a183172d149840a4` becomes `sha256-XSLa0FjVyADWWhFfkZ2iKTjFDda6mMXjoYMXLRSYQKQ=` but I couldn't find a way to go from one to the other:

```
$ echo 5d22dad058d5c800d65a115f919da22938c50dd6ba98c5e3a183172d149840a4 | base64
NWQyMmRhZDA1OGQ1YzgwMGQ2NWExMTVmOTE5ZGEyMjkzOGM1MGRkNmJhOThjNWUzYTE4MzE3MmQx
NDk4NDBhNAo=

$ echo XSLa0FjVyADWWhFfkZ2iKTjFDda6mMXjoYMXLRSYQKQ= | base64 -d
㡃-@%
```

Could you explain how the `hash = "sha256-0C94cOmB7dxpWzSXlLNt2OyhEt20qX9murBWUh52HLo=";` from your code became `wanted: sha256:1fhwfqg54mmhp9k7zadlvl9a3v6qdnrr95rlbdlxrvc1x5q7hbyh`?
