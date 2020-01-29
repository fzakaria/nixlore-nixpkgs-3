From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Wed, 29 Jan 2020 23:57:50 +0000
Message-ID: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Having all these setup-hooks like `wrap{Python,{G,Qt}Apps}Hook` that also wrap automatically has been a total pain. Intersecting any of these frameworks results in double (or more) wrapped files and it's just not a nice solution.

We should instead have none of these hooks do wrapping at all, just populate a shell array and forward it to `makeWrapperArgs`. After all these hooks run we run `wrapProgramsHook` which actually invokes `wrapProgram` on all paths mentioned in the array.

This idea was originally mentioned at https://discourse.nixos.org/t/wrappers-and-hooks-do-not-invoke-wrapprogram-directly/3551

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78792
