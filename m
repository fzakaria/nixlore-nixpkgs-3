From: "lowfatcomputing" <lowfatcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] urjtag: path fixes, more useflags, and enabled features
Date: Wed, 09 Sep 2015 09:17:06 +0000
Message-ID: <9742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9742
X-GitHub-Login: lowfatcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to use the UrJTAG package I submitted earlier some problems with it became apparent and are now fixed with this commit.
- fixed paths to `MANUFACTURERS` file, etc (for urjtag `detect` command) file by removing `DESTDIR=$(out)` _and_ removing `--prefix=/` [You were right](https://github.com/NixOS/nixpkgs/pull/9533#discussion_r38264576), @bjornfor 
- added more useflags
- enabled those features that work (such as readline support)
- switched to `svn` URL so that rev number can be included in version string: `UrJTAG 0.10 #2051` and so that one doesn't need to download the `web/` subdirectory.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9742
base-commit: fbaaa9cccc868bd9cb33b97c08997ca37e9a66b8
