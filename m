From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.yank: 2.3.0-unstable-2023-07-19 -> 2.3.0
Date: Fri, 18 Dec 2026 10:27:20 +0000
Message-ID: <603086.r6408770254@nixpkgs.nixlore.dev>
In-Reply-To: <603086@nixpkgs.nixlore.dev>
References: <603086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603086#pullrequestreview-6408770254
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The diff changed the `version`, and kept the `rev` as is.

Also, the code `acfd36e` is 28 commits newer than the `v2.3.0` release (fd80002).
Hence, the old label `2.3.0-unstable-2023-07-19` is correct and this PR should be closed.

```bash
❯ gh pr diff 603086 --repo NixOS/nixpkgs
   yank = mkTmuxPlugin {
     pluginName = "yank";
-    version = "2.3.0-unstable-2023-07-19";
+    version = "2.3.0";
     src = fetchFromGitHub {
       owner = "tmux-plugins";
       repo = "tmux-yank";

❯ git ls-remote https://github.com/tmux-plugins/tmux-yank refs/tags/v2.3.0
fd8000238b324005389076486a2e6e03dba1c64f        refs/tags/v2.3.0

❯ gh api repos/tmux-plugins/tmux-yank/compare/v2.3.0...acfd36e4fcba99f8310a7dfb432111c242fe7392 \
  --jq '"ahead_by: \(.ahead_by), behind_by: \(.behind_by)"'
ahead_by: 28, behind_by: 0

```
