From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: If you call wrapProgram twice on the same program, it breaks
Date: Wed, 09 Dec 2015 21:55:26 +0000
Message-ID: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was user error on my part, but as part of some automation, I accidentally called `wrapProgram` twice on the same program. The first invocation moved the binary `foo` to `.foo-wrapped`, and replaced `foo` with a script that called `.foo-wrapped`. The second invocation copied the wrapper script over `.foo-wrapped` and lost the original binary.

It seems like `wrapProgram` could fail loudly in that case, since I don't think it's ever desirable. Alternately, it could use a better name generation scheme that is collision-aware.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11586
