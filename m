From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: patch shebang of share/discourse/bin/dev
Date: Mon, 14 Dec 2026 20:26:34 +0000
Message-ID: <601307.c7712829777@nixpkgs.nixlore.dev>
In-Reply-To: <601307@nixpkgs.nixlore.dev>
References: <601307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601307#issuecomment-7712829777
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is adding an input `nodejs-slim_22`, why ?

Commit title says it all really: `$out/share/discourse/bin/dev` has an impure `#!/usr/bin/env node` shebang.
Adding a `nodejs` to `buildInputs` allows it to be patched automagically.
