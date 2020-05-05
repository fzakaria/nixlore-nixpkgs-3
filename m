From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: platformio package broken (on hardened NixOS)
Date: Tue, 05 May 2020 20:43:00 +0000
Message-ID: <86993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86993
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The platformio package seems to be broken.

Running the `pio` or `platformio` command after creating a shell `nix-shell -p platformio` creates the following crash:
```
** Message: 18:50:17.956: Requires Linux version >= 3.19 built with CONFIG_USER_NS
** Message: 18:50:17.959: Run: sudo sysctl -w kernel.unprivileged_userns_clone=1

** (process:6731): ERROR **: 18:50:17.960: main: unshare: Operation not permitted
Trace/breakpoint trap (core dumped)
```
**Expected behavior**

For the `pio` command, I expected the help text for the command.

**Additional context**

It seems like this might have to do with the hardening features of NixOS hardened.
I don't want to disable these features, because they're set to protect my system against attacks.

https://security.stackexchange.com/questions/209529/what-does-enabling-kernel-unprivileged-userns-clone-do

I looked at this briefly, but I'm not yet sure if it's platformio itself doing this or if the wrapping does something that might cause this.

**Notify maintainers**

The original maintainers don't seem to be maintaining this anymore, so I tagged the last/common committers. Let me know if you're interested in looking into this, otherwise I'll remove the mention.

@dotlambda @peterhoeg @fpletz @geistesk

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.7-hardened, NixOS, 20.09pre223023.fce7562cf46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(rick): `""`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86993
