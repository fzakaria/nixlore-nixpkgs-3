From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatpak: Make the tests patch easier to update
Date: Thu, 30 Jan 2020 00:05:27 +0000
Message-ID: <78794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we need to rewrite almost the whole [patch](https://github.com/NixOS/nixpkgs/blob/7adffb14cd129e919ccba8a7a285d409065d4357/pkgs/development/libraries/flatpak/fix-test-paths.patch#L52-L148) which is annoying and leads to reluctance to update Flatpak. We should try to make the bash code more procedural (e.g. add `get-dependencies : path → [ path ]`) and replace only that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78794
