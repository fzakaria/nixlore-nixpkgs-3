From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] A simple ADC downloader for upcoming darwin goodness
Date: Tue, 30 Sep 2014 05:05:57 +0000
Message-ID: <4327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4327
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ADC = Apple Developer Connection, where they host all their SDKs and other passworded downloads.

It assumes `adc_user` and `adc_pass` in `config`. Not sure of the best way to do this sort of thing, but this seems like a decent starting point. We can now use this to stuff xcode and friends into the nix store and package them nicely.

~~**Reviewers: please make sure that I'm doing the right things to prevent hydra from caching things downloaded from ADC. I'm setting unfree license on the output, but I'm not sure that's sufficient.**~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4327
base-commit: a4a35032113c90d64ec48d85b495e1cddc4a3d17
