From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support launching gnome-shell with RT scheduling
Date: Sat, 19 Oct 2019 09:32:11 +0000
Message-ID: <71381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71381
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Background

Capability wrappers are somewhat limited. They require the capability be part of the ambient set for it to survive execv's, ie. when the wrapper executes the source binary (https://github.com/NixOS/nixpkgs/pull/16654). This means any program spawned from a wrapped binary will also inherit the capabilities.

We really don't want programs launched from gnome-shell to inherit cap_sys_nice obviously. In particular bubblewrap fails to work if it possess any extra caps, breaking at least flatpaks and epiphany.

#### Our options
So as far as I can see we have two options:

- Actually copy `.gnome-shell-wrapped` to wrapperDir and set cap_sys_nic=+ep. This should be pretty easy, but also quite ugly (see [this comment](https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-84016619) for context).
- Patch mutter to drop inheritable, we could probably adopt [this unmerged commit](https://gitlab.gnome.org/GNOME/mutter/merge_requests/460/diffs?commit_id=c53c47ae123b03cc66044d2b846342123ecb3a01). This should probably work as the ambient set only propagates if inheritable is set.

cc @jtojnar @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71381
