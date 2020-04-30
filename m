From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gobject-introspection: Ensure the giDiscoverSelf is run before gappsWrapperArgsHook
Date: Thu, 30 Apr 2020 18:17:04 +0000
Message-ID: <86416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86416
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gappsWrapperArgsHook` tries to collect `GI_TYPELIB_PATH` environment variable so if we want it to see the path `giDiscoverSelf` adds, we need to force the order.

Fixes: #85515 

cc @worldofpeace @globin 

- [x] Tested using wrapGAppsHook test (https://github.com/NixOS/nixpkgs/pull/85976#issuecomment-622020545)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86416
base-commit: a60e61d6f12200a288ed28d87701d40efbbb6c85
