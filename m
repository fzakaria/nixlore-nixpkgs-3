From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [new] github-release
Date: Mon, 07 Sep 2015 21:05:15 +0000
Message-ID: <9702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9702
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

It's an:
- installation of the binary released in a tarball (from github releases page of the repository).
- BSD, Darwin and Linux (for bsd and darwin, i only checked the binary was installed correcly).

After build (linux x86-64):
``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:master x [19:34:22]
$ ls result/bin/github-release
result/bin/github-release

# tony at corellia in ~/repo/perso/nixpkgs on git:master x [19:34:24]
$ result/bin/github-release -h
Usage: github-release [global options] <verb> [verb options]

Global options:
-h, --help           Show this help
-v, --verbose        Be verbose
-q, --quiet          Do not print anything, even errors (except if --verbose is specified)

Verbs:
delete:
-s, --security-token Github token (required if $GITHUB_TOKEN not set)
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag of release to delete (*)
download:
-s, --security-token Github token ($GITHUB_TOKEN if set). required if repo is private.
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag to upload for (*)
-n, --name           Name of the file (*)
edit:
-s, --security-token Github token (required if $GITHUB_TOKEN not set)
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag to edit the release of (*)
-n, --name           New name of the release (defaults to tag)
-d, --description    New description of the release (defaults to tag)
--draft          The release is a draft
-p, --pre-release    The release is a pre-release
info:
-s, --security-token Github token ($GITHUB_TOKEN if set). required if repo is private.
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag to query (optional)
release:
-s, --security-token Github token (required if $GITHUB_TOKEN not set)
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag to create a release from (*)
-n, --name           Name of the release (defaults to tag)
-d, --description    Description of the release (defaults to tag)
--draft          The release is a draft
-p, --pre-release    The release is a pre-release
upload:
-s, --security-token Github token (required if $GITHUB_TOKEN not set)
-u, --user           Github user (required if $GITHUB_USER not set)
-r, --repo           Github repo (required if $GITHUB_REPO not set)
-t, --tag            Git tag to upload for (*)
-n, --name           Name of the file (*)
-f, --file           File to upload (use - for stdin) (*)

```
After installation:
``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:add-github-release o [19:40:45]
$ nix-env -f . -iA github-release
installing ‘github-release-0.6.2’
building path (s) ‘/nix/store/yfwiz6njw299vwyn96c1n93rj3idqy0w-user-environment’
created 294 symlinks in user environment

# tony at corellia in ~/repo/perso/nixpkgs on git:add-github-release o [19:41:04]
$ which github-release
/home/tony/.nix-profile/bin/github-release

# tony at corellia in ~/repo/perso/nixpkgs on git:add-github-release o [19:41:09]
$ github-release -h
Usage: github-release [global options] <verb> [verb options]

Global options:
-h, --help           Show this help
-v, --verbose        Be verbose
-q, --quiet          Do not print anything, even errors (except if --verbose is specified)
```
Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9702
base-commit: 9006f793ad1cee84c18ece1d4a772289c7e48dfb
