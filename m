From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decide how to handle GHC(JS) plugins
Date: Sun, 28 May 2017 18:33:18 +0000
Message-ID: <26192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26192
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To resolve #25595, I'm undoing the change where I put the `ghcEnv` of all `haskellBuildInputs` on `$PATH`: 132b503aacb7d

If we want to support plugins, we'll need to come up with some way that doesn't result in so many symlink forests being created.

Pinging @ryantrinkle & @3noch: if you still want/need this feature and want to rework it, let me know. If not, let me know so I can close this issue out.

If we want to rework this, a minimal test case of package that uses a plugin would be helpful. One possible solution that comes to mind: rather than using the environment consisting of all `haskellBuildInputs` per package in the build graph, instead use a separate argument like `haskellPluginInputs` and create one environment that can be shared across packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26192
