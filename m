From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Mon, 12 Oct 2015 14:17:25 +0000
Message-ID: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapGAppsHook seems to be called twice for a mysterious reason. I've added a little guard making sure that if that happens, it doesn't just delete the binary, which is what it was doing before. Instead, it will wrap the wrapper.

leksah needs deps on defaultIcontTheme, wrapGAppsHook, gtk3 and a the right path to leksah-server which this commit provides.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10351
base-commit: f51c54ba022f35a578e9bae5774ec4e552420435
