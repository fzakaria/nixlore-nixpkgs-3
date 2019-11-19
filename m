From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: fix compilation with libgif 5.2
Date: Tue, 19 Nov 2019 20:23:35 +0000
Message-ID: <73040.c555695920@nixpkgs.nixlore.dev>
In-Reply-To: <73040@nixpkgs.nixlore.dev>
References: <73040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73040#issuecomment-555695920
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm hash mismatch:

```
100   426  100   426    0     0    432      0 --:--:-- --:--:-- --:--:--   432
hash mismatch in fixed-output derivation '/nix/store/0av5md9blfybkbb6czsv84kd4rmfhn24-download.php?file_id=47859':
  wanted: sha256:1bwi50qr7wlf8dm3bf7clnly0l69v3nk8gh9h8pdlnhsb52d311j
  got:    sha256:0aimayzgi5065gkcfcr8d5lkd9c0471q7dqmln42hjzq847n6d5y
```

@marius851000: Keep in mind that if you used `nix-prefetch-url` or something like that, you'd have a cached version in your store, but fetchpatch normalizes the patch and so the checksum actually turns out to be different.
