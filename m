From: "brianegge" <brianegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esbmc: init at 8.5
Date: Thu, 31 Dec 2026 16:13:08 +0000
Message-ID: <570846.c8259239195@nixpkgs.nixlore.dev>
In-Reply-To: <570846@nixpkgs.nixlore.dev>
References: <570846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570846#issuecomment-8259239195
X-GitHub-Login: brianegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested change for macOS (aarch64-darwin), one commit on top of this PR: https://github.com/brianegge/nixpkgs/commit/379ca063ba50726ba21cfa8a719f4244f731b7fb (branch `esbmc-darwin`)

```
                 build   sandboxed build   upstream v8.5 regression tests, same 95 sampled
aarch64-darwin   ok      ok                90 pass, 5 fail   (with this commit; tests run on the unsandboxed build)
aarch64-linux    ok      ok                90 pass, 5 fail   (this PR, unmodified)

x86_64-linux, aarch64-linux: drvPath identical with and without this commit
```

`--32` abort from my earlier comment:

```
                                 ENABLE_BUNDLE_LIBC_32BIT   esbmc f32.c --z3 --32
this PR                          OFF                        Aborted (134)
official v8.5 linux aarch64      OFF                        Aborted (134)
official v8.5 linux x86_64       ON                         VERIFICATION SUCCESSFUL
```

Disclosure: the commit was written, and the tests run and compiled, with Claude Code (Claude Opus 5.6).
