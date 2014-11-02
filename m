From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add gitlab and gitlab-shell.
Date: Sun, 02 Nov 2014 23:33:32 +0000
Message-ID: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to make several adjustments to make it work with nixos:
- Replace relative config file lookups with ENV variable.
- Modify gitlab-shell to not clear then environment when running
  pre-receive.
- Modify gitlab-shell to write some environment variables into
  the .authorized_keys file to make sure gitlab-shell reads the
  correct config file.

The current version requires the user to install the gitlab-shell
package into the systemPackages environment because
/run/current-system/sw/bin/gitlab-shell is hard-coded in the
.authorized_keys file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4796
base-commit: e02fdb5525917c1262bb7b60163ece96608fba54
