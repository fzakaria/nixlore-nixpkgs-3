From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LastPass extension not working with FF 71.
Date: Tue, 17 Dec 2019 12:41:54 +0000
Message-ID: <75818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75818
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Unable to authenticate in the LastPass extension.

**To Reproduce**

Steps to reproduce the behavior:

1. Install Firefox.
2. Install the LastPass extension.
3. Attempt to authenticate:
- when invoking the extension via its toolbar icon simply nothing happens
- when invoking it through a pop up dialog when prompted to supply credentials to an account stored in LastPass the screen gets stuck on the spinner icon

**Expected behavior**

LastPass is functional.

**Additional context**

Digging a bit into it lead me to https://bugzilla.mozilla.org/show_bug.cgi?id=1601707 however it appears some of form of the patch has been incorporated both into master and 19.09 (https://github.com/NixOS/nixpkgs/pull/75169 & https://github.com/NixOS/nixpkgs/pull/75184). As far as I can tell however it wasn't the final version of the patch from the upstream bug report.
A rebuild with the final version applied to an earlier 19.09 fixed my particular issue. I can't however vouch for any impact on other extensions nor am I presently able to re-test atop latest 19.09.
`firefox-bin` package works without any issues.

**Metadata**

- system: `"x86_64-linux"`
 - host os: `Linux 5.4.3, NixOS, 19.09.1594.fbe321e6669 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1594.fbe321e6669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox{,-unwrapped}
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75818
