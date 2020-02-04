From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urweb: runtime include icu headers.
Date: Tue, 04 Feb 2020 12:12:42 +0000
Message-ID: <79218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79218
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
urweb compiler fails with can't resolve `<unicode/utypes.h>` error in runtime.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -i urweb
2. urweb hello (expecting hello word project)

**Expected behavior**
Binary should work out of the box.

**Additional context**
Add any other context about the problem here.

**Metadata**
- [This is the upstream change](https://github.com/urweb/urweb/commit/c2a217f9121dd865122bc6150c53e77bd662050d) which I believe introduced the problem.
- [This is a nixpkgs commit](https://github.com/NixOS/nixpkgs/pull/62266) which I believe broke this.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: urweb
# a list of nixos modules affected by the problem
module:
```
**Workaround**

Make sure header is include path when using `urweb`. The simplest in my opinion is to use nix-shell for development:
```nix
mkShell {
 buildInputs = [ icu ];
}
```
I'll try to open PR with fix myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79218
