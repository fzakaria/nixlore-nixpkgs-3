From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.3.0-rc.4 -> 0.4.0-rc.1
Date: Fri, 01 Jan 2027 14:06:16 +0000
Message-ID: <607731.r6583787720@nixpkgs.nixlore.dev>
In-Reply-To: <607731@nixpkgs.nixlore.dev>
References: <607731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607731#pullrequestreview-6583787720
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't merge this.

In `0.4.x`, keeping `DSH_CLIENT_BUILD_PROFILE="official"` with the default `build` script omits `DSH_CLIENT_TITLE` and runs unnecessary aggregate typechecks

Several NixOS runtime paths are broken. `packages/util/ripgrep/src/index.ts` relies on `@vscode/ripgrep` which is missing under `--ignore-scripts`, `packages/terminal/terminal-bash/src/config.ts` hardcodes `/bin/bash`, and `packages/api/workspace-controller/src/default-directory.ts` invokes `xdg-user-dir` without providing `xdg-user-dirs`.
