From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide regulatory.db info via /lib/firmware when supported
Date: Thu, 07 Mar 2019 22:53:21 +0000
Message-ID: <57053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57053
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Newer kernels (4.15+) can look for wireless regulatory info from `/lib/firmware` (for us this is `/run/current-system/firmware`  I think?),
replacing the need for user-space helper like `crda`.
(at least in the common case, I believe)

## Links to resources/related info

* https://git.kernel.org/pub/scm/linux/kernel/git/mcgrof/crda.git/commit/ <-- latest CRDA git adds note about this
* Not the same as the `internal` regdb, although I'm not sure the difference is as important for NiXOS'ers compared to other distributions. Info on internal: https://wireless.wiki.kernel.org/en/developers/regulatory/crda#config_cfg80211_internal_regdb
* https://bugs.archlinux.org/task/57563

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57053
