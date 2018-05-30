From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #41213: gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Wed, 30 May 2018 13:52:57 +0000
Message-ID: <41214.c393170142@nixpkgs.nixlore.dev>
In-Reply-To: <41214@nixpkgs.nixlore.dev>
References: <41214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41214#issuecomment-393170142
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I doesn't necessarily needs to.
I just thought it was cleaner to bump to a newer version.

But considering the other fixes regarding `svn:global-ignores`, ignoring of subpaths and timeouts, the bump might be a good idea anyways:

```
3ad67d2 src.pro: add target.path and INSTALLS
0a71ed4 src.pro: only use git to get version if VERSION is not set before
6d0b8a6 src/src.pro: allow overriding SVN_INCLUDE, APR_INCLUDE
024b6b5 src/repository: remove absolute path to cat binary
496fd52 Make git fast-import timeout configurable (#39)
f00d5a5 Do not output the generated .gitignore contents in dry-run mode or it ends up in the log
5e1038a Make sure the fast import process is started before writing to it, otherwise Qt 5 will warn about the not running process
51dab7f Fix inconsistent whitespacing
d9faf96 Do not set the working directory of the fast import processes in dry-run or create-dump mode, as the directory will not exist there and Qt 5 does not quite like that
f3cc079 Do not try to recursively dump a file
e910002 Also consider svn:global-ignores when generating .gitignore files and fix wrong patterns not correctly migrated from svn:ignore (#34)
61ebde7 Do not warn about svn:mergeinfo, it is usually taken care about already by creating merge commits or cherry-pick commits
7085d41 Fix a type in debug output
cf94ee3 Fixed ignoring of subpaths inside a repository (implemented rule matching for recursiveDumpDir) (#33)
efba961 Add LICENSE file containing GPLv3 to the source tree. (#32)
6b1ed63 Fixed package install command for Ubuntu into README file. (#31)
c7864da Always mark repositories case-sensitive (#21)
abc0951 Add package install command for Ubuntu to README.md (#25)
```
