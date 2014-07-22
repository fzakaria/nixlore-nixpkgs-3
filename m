From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsndfile fails to build on darwin (cannot find symbols for x86_64)
Date: Tue, 22 Jul 2014 23:23:00 +0000
Message-ID: <3347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3347
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-shell --pure` with [this `default.nix`](https://gist.github.com/CRogers/c0e19a02cfbf7723123e#file-default-nix) results in [this build failure](https://gist.github.com/CRogers/c0e19a02cfbf7723123e#file-output-log). Notably, it errors out about not being able to find symbols:

```
Undefined symbols for architecture x86_64:
  "_ogg_page_eos", referenced from:
      _ogg_vorbis_open in ogg_vorbis.o
      _vorbis_read_sample in ogg_vorbis.o
      _vorbis_write_samples in ogg_vorbis.o
      _vorbis_close in ogg_vorbis.o
  "_ogg_page_granulepos", referenced from:
      _ogg_vorbis_open in ogg_vorbis.o
...
ld: symbol(s) not found for architecture x86_64
collect2: ld returned 1 exit status
```

I'm on OS X 10.9.2. This means I can't use the SDL haskell package :/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3347
