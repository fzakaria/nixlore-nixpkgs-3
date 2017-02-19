From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a default search path to vulkan-loader
Date: Sun, 19 Feb 2017 11:08:31 +0000
Message-ID: <22990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22990
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://github.com/NixOS/nixpkgs/pull/22284 for previous discussion. Currently loader uses XDG paths for discovering Vulkan drivers but this shouldn't work with SUID binaries like [in related VirtualBox issue](https://github.com/NixOS/nixpkgs/issues/22760) because one can [inject malicious library otherwise](https://github.com/KhronosGroup/Vulkan-LoaderAndValidationLayers/issues/1492). Adding `mesa.driverLink` as a fallback path should fix this -- what do you think?

cc @Ralith @corngood

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22990
