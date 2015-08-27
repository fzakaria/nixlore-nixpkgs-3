From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdelibs has propagated dependency on cmake, automoc
Date: Thu, 27 Aug 2015 15:14:15 +0000
Message-ID: <9478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9478
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such propagated dependencies are bad because they cause unnecessary bloat of the runtime closure (e.g. cmake is ~47 MB).

@ttuegel Can you change the `propagatedNativeBuildInputs` to regular build inputs in `pkgs/applications/kde-apps-15.04/default.nix`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9478
