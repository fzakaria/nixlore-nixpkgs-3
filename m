From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Fri, 29 Nov 2019 12:17:09 +0000
Message-ID: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Why is `/bin/sh` linked to `bash` instead of a "real" `sh`?
<https://github.com/NixOS/nixpkgs/blob/0c3a28f08f207a0b074d5ecbbed21b5b045f690f/nixos/modules/config/shells-environment.nix#L139-L140>

If `bash` is truly needed it should refer to `/usr/bin/env bash` or I guess `/bin/bash` if it was added alongside existing `/bin/sh`?

I've seen several explanations saying `/bin/sh` exists because POSIX requires it (sounds like compliance to me) but `/bin/bash` isn't required so it doesn't exist on nixos systems to make it visible when things try to hit `/bin/bash` and help map dependencies ...
<https://discourse.nixos.org/t/thoughts-from-a-new-nixos-user/2135/14>
But then `/bin/sh` isn't the actual POSIX compliant `sh` and is in-fact non-POSIX compliant GNU Bash. So you can erroneously list a `sh` dependency but due to using double square brackets `[[` you'd actually have a `bash` (or some other shell that supports `[[`).

If someone could give me an explanation as to why this is the case that'd be great.

**To Reproduce**
Steps to reproduce the behavior:
```sh
[x@nixos:~]$ sh -c 'if [[ $HOSTNAME == test ]]; then echo fail &> foo; fi'

[x@nixos:~]$ bash -c 'if [[ $HOSTNAME == test ]]; then echo fail &> foo; fi'

[x@nixos:~]$ dash -c 'if [[ $HOSTNAME == test ]]; then echo fail &> foo; fi'
dash: 1: [[: not found

[x@nixos:~]$ docker run -it debian:buster-slim /bin/sh -c 'if [[ $HOSTNAME == test ]]; then echo fail &> foo; fi'
/bin/sh: 1: [[: not found
```
**Expected behavior**

I expect `/bin/sh` (and `/run/current-system/sw/bin/sh`) to not have bash-isms.
If `bash` is needed can't we just use `/usr/bin/env bash` or add a `/bin/bash` symlink etc...
(I have seen methods to change `/bin/sh` [with the warnings] but it seems like there's no official way to swap out `/run/current-system/sw/bin/sh` and I'd guess it'd be even more potentially destructive)

It seems very arbitrary that `/bin/bash` shouldn't exist to help map dependencies but if I have a module with `bash` scripts hitting `sh` everything will still run just fine and there's no proper dependency mapping there. And that's excluding the principal that POSIX required shell should probably be a POSIX shell so that I can easily swap it out for something else like `dash` as you'd expect if all dependencies are mapped.
The fact that I can't put a POSIX shell in the position of `/bin/sh` means that dependencies simply are not being mapped in this case.

Anyway I'd love to hear peoples thoughts. I haven't been around nixos that long so I can't exactly waltz in and assert this is now nixos should be to meet its mission statement.
If nixos is commited to treating `/bin/sh` as a `bash` shell then I guess I'll just swap out `sh` at the level of my user rather than at the system level.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74627
