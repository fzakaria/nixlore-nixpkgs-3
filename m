From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add keepass password manager and update mono DLLMap.
Date: Sun, 09 Jun 2013 21:27:44 +0000
Message-ID: <606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the keepass password manager. To make it run I had to modify mono's config "DLLMap" so that mono could find libX11 and libgdiplus at runtime.

http://www.mono-project.com/Config_DllMap

I don't think my changes to mono cover all of the possible "DLL Missing" errors but they do make a basic winforms application like keepass work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606
base-commit: 2c7a6f14c37372276e48e84c405f04c4cdd2f48b
