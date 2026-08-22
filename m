From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sat, 22 Aug 2026 16:35:06 +0000
Message-ID: <555390.c5381449075@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#issuecomment-5381449075
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822163506.1nzCRbK8DqZQXX6dcYv-SJ3gjP-5v1hW1P3U-5Upfxg@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555390 --additional-package bun-unwrapped --additional-package bun`
Commit: `4cb470fffd554ea34c6e1d09b59c41864519697b`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- cyberstrike
- kilo
- mystmd

  :white_check_mark: 28 packages built:

- atuin-desktop
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- bun
- bun-unwrapped
- context-mode
- duplicati
- filen-cli
- ghui
- gitlab-ci-local
- gitlab-duo
- gleam
- gowebly
- beam27Packages.livebook
- hunk
- beam28Packages.livebook
- iloader
- kulala-core
- beam29Packages.livebook
- models-dev
- handy
- opencode
- opencode-desktop
- swagger-typescript-api
- kulala-fmt
- jxscout
- vimPlugins.kulala-nvim

---

Error logs: `aarch64-darwin`

cyberstrike
<pre>    &quot;rekram1-node&quot;,
    &quot;thdxr&quot;,
    &quot;kommander&quot;,
    &quot;jayair&quot;,
    &quot;fwang&quot;,
    &quot;adamdotdevin&quot;,
    &quot;iamdavidhill&quot;,
    &quot;cyberstrike-agent[bot]&quot;,
    &quot;R44VC0RP&quot;
  ]
}
Generated models-snapshot.ts
Loaded 22 migrations
building cyberstrike-darwin-arm64
11227 | var module = await import(`@opentui/core-${process.platform}-${process.arch}/index.ts`);
                                  ^
error: Could not resolve: &quot;@opentui/core-darwin-arm64/index.ts&quot;. Maybe you need to &quot;bun install&quot;?
    at /nix/var/nix/b/0miwkl6pc5dhmflr2kwc6r3kdg/source/node_modules/.bun/@opentui+core@0.1.88+8e67d58793ed4a15/node_modules/@opentui/core/index-nkrr8a4c.js:11227:27

Bun v1.4.0 (macOS arm64)</pre>

kilo
<pre>    &quot;Sureshkumars&quot;
  ]
}
Loaded 18 migrations
Prepared models snapshot from /nix/store/0x46bygby24fp1rrakchff7f2x1m3hj3-models-dev-sdk-v0.0.5-unstable-2026-08-13/dist/_api.json (184 providers, 6293 models)
building Kilo Console
$ vite build
env: node: No such file or directory
error: script &quot;build&quot; exited with code 127
88 |     stdout: &quot;inherit&quot;,
89 |     stderr: &quot;inherit&quot;,
90 |     windowsHide: true,
91 |   })
92 |   const code = await proc.exited
93 |   if (code !== 0) throw new Error(`Kilo Console build failed with exit code ${code}`)
                                 ^
error: Kilo Console build failed with exit code 127
      at buildKiloConsole (/nix/var/nix/b/6kghg3kn1s7nz36ii44mb3jmxm/source/packages/opencode/script/build.ts:93:29)

Bun v1.4.0 (macOS arm64)</pre>

mystmd
<pre>myst-roles:build: [clean] error: script &quot;clean&quot; exited with code 127
myst-roles:build: ERROR: &quot;clean&quot; exited with 127.
myst-templates:build: [clean] $ rimraf dist
myst-to-html:build: [clean] $ rimraf dist
myst-to-html:build: [clean] /nix/store/szpwxfkbnw35ayiav64w8vxipsf6viwl-bash-5.3p15/bin/bash: line 1: rimraf: command not found
myst-to-html:build: [clean] error: script &quot;clean&quot; exited with code 127
myst-to-html:build: ERROR: &quot;clean&quot; exited with 127.
myst-roles:build: error: script &quot;build&quot; exited with code 1
myst-to-html:build: error: script &quot;build&quot; exited with code 1
myst-roles:build: ERROR: command finished with error: command (/nix/var/nix/b/510kpkxqcp168jd32mrilvkra5/source/packages/myst-roles) /nix/store/nr3kffl1p9366sdwyj5j6rlp3izqc78g-bun-1.4.0/bin/bun run build exited (1)
myst-roles#build: command (/nix/var/nix/b/510kpkxqcp168jd32mrilvkra5/source/packages/myst-roles) /nix/store/nr3kffl1p9366sdwyj5j6rlp3izqc78g-bun-1.4.0/bin/bun run build exited (1)

 Tasks:    10 successful, 20 total
Cached:    0 cached, 20 total
  Time:    6.309s
Failed:    myst-roles#build

    ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)
error: script &quot;build&quot; exited with code 1</pre>
