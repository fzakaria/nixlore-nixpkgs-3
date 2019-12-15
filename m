From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg package has build timestamps in manpages
Date: Sun, 15 Dec 2019 10:41:50 +0000
Message-ID: <75687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75687
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The gnupg package leaks the time of the build into the manpage headers, making the build undeterministic.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A gnupg --check`

**Expected behavior**
The manpages should have the same headers each time.

**Additional context**
The manpages have the build time in their headers.

The gnupg source `tar.bz2` ships with a `doc/defsincdate` file holding the timestamp of the last commit in that release. The build process is supposed to take the contents of that file and pass it as the `--date` parameter to the `yat2m` tool which generates the manpages.

Unfortunately, at this point the file is empty. I'm not sure yet where in the process the file is emptied, so since it's unclear to me if this is an upstream issue or a problem in the way we are invoking the build, I'm reporting it here for now.

/cc @peti @fpletz @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75687
