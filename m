From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use prebuilt GHC to compile hscolor
Date: Tue, 12 Dec 2017 18:15:12 +0000
Message-ID: <32609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32609
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently if one changes `generic-builder.nix` for haskell and builds package for GHC 8.0.2, two GHCs are rebuilt. On darwin my feedback loop takes 4h+.

I suggest we package up `hscolor` using prebuilt binary GHC and just run `make && make install` to get the binary. 

Meanwhile one can use https://gist.github.com/cleverca22/60c46368afb999c16224fc17af5c538d by @cleverca22 for rapid development on `generic-builder.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32609
