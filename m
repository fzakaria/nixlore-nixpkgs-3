From: "greedy" <greedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opam wrapper causes 'opam env' to pollute user environment
Date: Wed, 20 Nov 2019 04:17:48 +0000
Message-ID: <73798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73798
X-GitHub-Login: greedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The opam package uses a wrapper script to add aspcud, unzip, curl, getconf, and (on linux only) bubblewrap to $PATH since these tools are invoked from opam. This interacts poorly with 'opam env' which is used to update the shell environment for the selected opam switch. 'opam env' prints environment modification commands that incorporate the extended PATH from the wrapper. Commonly opam sets up a shell prompt hook to run 'opam env' every prompt which causes these paths to be added every prompt resulting in some comically long PATH variables.

I'm not sure of the best way to fix this issue. Some possibilities:

1. Dispense with the wrapper. To use opam the user will just have to ensure the requisite tools are available. This will potentially create other problems (see #16938 that added the wrapper to ensure the aspcud solver was available and subsequently #39619 to fix #14466). However, opam still needs other tools on the path for full functionality (e.g. tar, patch, vcs, a build environment).
2. Patch opam so that tools are invoked with absolute paths into the store. It'd be nice to find a way to do this that is upstreamable.
3. Add these dependent packages to propagatedBuildInputs instead of extending path in the wrapper.

**To Reproduce**

Steps to reproduce the behavior:
1. Install the opam package
2. Run 'opam init' and allow it to set up a shell hook
3. Open a new shell and notice that aspcud, unzip, curl, getconf, and (on linux only) bubblewrap are now in $PATH
4. Observe every time the prompt is shown these store paths are duplicated in $PATH 

**Expected behavior**

These store paths should not be added to the user's $PATH variable.

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(gereedy): `"nixpkgs-20.03pre202090.93e8c34e2e4"`
 - channels(root): `"nixpkgs-20.03pre202090.93e8c34e2e4"`
 - nixpkgs: `/Users/gereedy/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: opam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73798
