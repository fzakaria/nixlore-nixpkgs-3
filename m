From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.xserver.layout should verify its value
Date: Thu, 08 Jan 2015 11:25:01 +0000
Message-ID: <5638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5638
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that the correct ISO 3166-1 country code for the united kingdom, is actualy `gb`.

before then, I assumed that something in the interaction between nixos|X|kde was broken and it was impossible to update the locale.

weirdly enough, `i18n.consoleKeyMap` requires `uk` and not `gb`, but it notifies of an error if you select `gb`.

Similarly, `i18n.defaultLocale` gives you an error if you select `en_UK.UTF-8` instead of `en_GB.UTF-8`

`services.xserver.layout` instead silently fails and doesn't change the layout if you specify an incorrect code by mistake

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5638
