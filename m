From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Properly fix nixos-version --hash when building from Git
Date: Tue, 09 Aug 2016 12:33:30 +0000
Message-ID: <17610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17610
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all sorry for not reviewing #17218 in the first place.

The changes here IMHO follow a better approach by using the .git directory directly for fetching the hash rather than placing an additional `.git-revision` file beneath it containing the same redundant information.

@bennofs: Can you test whether these changes work for you as well?

Cc: @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17610
base-commit: b0b0a45bb1277e77528a0216a0f697540ef659a6
