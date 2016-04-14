From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 16:33:16 +0000
Message-ID: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Google chrome uses some rather unusual approach to set it's `LD_LIBRARY_PATH`:

```
  env = buildEnv {
    name = "google-chrome-env";
    paths = [ pango cairo ...  ]
  }

  LD_LIBRARY_PATH="${env}/lib:${env}/lib64"
```

etc.

In current master (366c19ffd8bda28012081e660beb45e52686c29e) this doesn't work anymore as google-chrome can't find `libpangocairo.so`. This happens because it isn't in the `buildEnv`s output.

`nix-build . -A pango` generates `results-dev` with only contains `/lib/pkgconfig/...`, not `libpangocairo.so`.

To fix this, I had to change `pango` to `pango.out` (not permanently, just as a check) which contains the necessary libs in `/lib`. Unfortunately, google-chrome continues failing to start, this time by failing to load `libdbus.so`. 

This leads me to the assumption that this goes deeper and is related to the `closure-size` merge.
### Steps to reproduce

`nix-build . -A google-chrome && result/bin/google-chrome`
`nix-build . -A pango`
`nix-build . -A pango.out`
## Technical details
- System: 3ae4d2a and later
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.366c19f

CC @vcunat @msteen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14695
