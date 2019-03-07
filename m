From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium dev and beta might be vulnerable to CVE-2019-5786
Date: Thu, 07 Mar 2019 04:40:33 +0000
Message-ID: <57007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57007
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I spent some time trying to figure out whether dev and beta are vulnerable. It seems like the commit which fixes the vulnerability is this one:

https://github.com/chromium/chromium/commit/ba9748e78ec7e9c0d594e7edf7b2c07ea2a90449 (for dev)

https://github.com/chromium/chromium/commit/0b8ac062693ce67019dfef28f76e0c79db8fa0a3 (for beta)

The first dev tag is 74.0.3721.0, the version I see in nixpkgs is 74.0.3717.0

The first beta tag is 73.0.3683.60, the version I see in nixpkgs is 73.0.3683.56

@bendlas @Infinisil @ivan 

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57007
