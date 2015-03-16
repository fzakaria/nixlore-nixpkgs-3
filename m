From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove unnecessary uses of static ids
Date: Mon, 16 Mar 2015 23:04:38 +0000
Message-ID: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous discussion here https://github.com/NixOS/nixpkgs/pull/6722

Briefly, static ids should be used only for users/groups that have data portability requirements, otherwise the uid/gid may as well be dynamically allocated at system activation.

The purpose of this issue is tracking down services which do not require data portability and replace uses of static ids with `null`, causing the id to be dynamically allocated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6843
