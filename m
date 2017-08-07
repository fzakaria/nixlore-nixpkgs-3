From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common-config: Refactor, clean up
Date: Mon, 07 Aug 2017 10:39:59 +0000
Message-ID: <27949.c320630584@nixpkgs.nixlore.dev>
In-Reply-To: <27949@nixpkgs.nixlore.dev>
References: <27949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27949#issuecomment-320630584
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Err, why? The categories were definitely meaningful, in fact even more categorized was planned & would be much better: https://github.com/NixOS/nixpkgs/pull/12158/files. After this change it's now completely impossible to see the reasons of why e.g. `ATOMIC64_SELFTEST` or `DEVKMEM` are set like they are,
or which options should those NixOS users disable who don't want wireless support. 

And why painstakingly split these by kernel version instead of just letting the question mark do its thing? E.g.:
````
# Disable various self-test modules that have no use in a production system
￼ -  ASYNC_RAID6_TEST? n
￼ -  ATOMIC64_SELFTEST? n
￼ -  BACKTRACE_SELF_TEST? n
....
````
The only purpose of these is to disable unnecessary stuff, and if the symbol doesn't exist, then there is simply nothing to do, the end result is the same either way! The version of the kernel didn't matter a single bit to NixOS.

This file is completely unmaintainable right now.
