From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tasty-rerun build failure
Date: Fri, 04 Jan 2019 06:06:29 +0000
Message-ID: <53384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53384
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting up a new macos system (which defaults to unstable channel) tonight, but ran into a dependency build failure while building git-annex. Specifically, tasty-rerun build fails... `Encountered missing dependencies: tasty >=0.10 && <1.2`

My existing system is fine at `nixpkgs-19.03pre161900.61c3169a0e1`. The failing system is at `nixpkgs-19.03pre164964.b0f40b78513`

Looks related to #52995 and #52929. It looks like the patch in 2534dddaa96af8faa442ba7ac360966c7990e773 addresses the same problem.

### Steps to reproduce

nix-shell -p gitAndTools.gitAnnex

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(abathur): `"darwin, nixpkgs-19.03pre164964.b0f40b78513"`
 - nixpkgs: `/Users/abathur/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53384
