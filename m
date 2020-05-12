From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell doesn't see new applications without restarting
Date: Tue, 12 May 2020 13:43:10 +0000
Message-ID: <87668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87668
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When installing e.g. Slack in my user account, it creates the `slack.desktop` file in `.nix-profile/share/applications` and updates `mimeinfo.cache` as well.

However, Gnome-shell doesn't know about these applications until you restart it (for normal users this means actually rebooting), a bit drastic.

**To Reproduce**
Steps to reproduce the behavior:
1. Run gnome3 as your desktop
2. get Slack in your profile (nix-env or home-manager)
3. notice gnome-shell doesn't know about Slack

**Expected behavior**
NixOS would kick gnome-shell into rescanning

**Additional context**
It could be that gnome-shell has listeners on the mimeinfo.cache files, but they don't work on NixOS since all store files are immutable and have the same mtime. Furthermore, the parent directories are symlinks.

It seems to me that we need to patch gnome-shell to e.g. poll the inode of the cache files or fix the listener to understand trees of symlinks.

**Notify maintainers**
      @hedning
      @jtojnar
      @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87668
