From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: Unable to find pkexec or kdesudo.
Date: Tue, 12 May 2020 13:24:36 +0000
Message-ID: <76526.c627342959@nixpkgs.nixlore.dev>
In-Reply-To: <76526@nixpkgs.nixlore.dev>
References: <76526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76526#issuecomment-627342959
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug around the source code of the `sudo-prompt` (which VS Code uses) and found that when it's trying to run `pkexec` or `kdesudo` it also runs `/bin/bash` here: https://github.com/jorangreef/sudo-prompt/blob/master/index.js#L154.

I was able to fix it this way:

1. Cherry-picked the reverted commit from https://github.com/jorangreef/sudo-prompt/issues/77#issuecomment-445882729 (it fallbacks to which for finding `pkexec`)
2. Replaced `/bin/bash` with `/usr/bin/env bash` in https://github.com/jorangreef/sudo-prompt/blob/master/index.js#L154.

I could make PR with the fix. However, I am not sure if this is the best way to solve this. Do all Linux distros have `/usr/bin/env`?

**EDIT:** I submitted a PR https://github.com/jorangreef/sudo-prompt/pull/123
