From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Wed, 15 Apr 2020 15:23:20 +0000
Message-ID: <85307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Support for `npapi` plugins (except for flash) was dropped from `firefox` some time ago. None of the versions in `nixpkgs` actually supports them.
So remove support for them from the wrapper. 
 
###### Things done

* Verified that the hash does not change when building with default options
* Tested that building with one of the removed `nixpkgs` options throws an error as expected

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85307
base-commit: 6109f94f8aba6a3cc8df50005dbaf127d1de2a14
