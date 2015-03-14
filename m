From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlabel is non-deterministic
Date: Sat, 14 Mar 2015 00:57:28 +0000
Message-ID: <6795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6795
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generating ISO images results in non-deterministic behavior due to the use of `mlabel`, as pointed out by @vcunat [here](https://github.com/bobvanderlinden/nixpkgs/commit/e478354cd4effa32b323bf49662417eef563d810#commitcomment-10190892).

It seems `mlabel` rewrites the creation time of the root directory of the fat filesystem. It uses `localtime` to retrieve the current time.
- Should this be solved with a patch in mlabel?
- ~~By not using mlabel (maybe set the label at creation of filesystem if that would help)?~~
- By faking localtime? ([using libfaketime](https://github.com/bobvanderlinden/nixpkgs/commit/21993e04c9f33ab32bfcc19b81fab91b499fd2ec))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6795
