From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchpatch: allow callers to specify postFetch sensibly
Date: Tue, 03 Oct 2017 16:50:51 +0000
Message-ID: <30063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30063
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this fix, it seemed to be trying to merge our `postFetch` with the patch normalization logic, but accidentally clobbering the whole thing with the passed-in value.

###### Motivation for this change

I tried to pass in `postFetch` but it clobbered the patch normalization logic, causing the hash to change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30063
base-commit: b465d9c1fff4e92d6790e10dafc6a578c44ac98e
