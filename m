From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use non-official branding by default for Pale Moon
Date: Tue, 13 Mar 2018 17:33:58 +0000
Message-ID: <36917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36917
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest dropping Pale Moon, because it's currently built with non-standard options and native libraries and upstream is aggressive towards this. For context, see: https://github.com/jasperla/openbsd-wip/issues/86 and https://github.com/nylira/prism-break/issues/1385#issuecomment-371951915.

Pale Moon redistribution policy: https://www.palemoon.org/redist.shtml

I should note that there are no legal repercussions for redistribution, so no need to pull it from cache, but would be nice to resolve this prior to 18.03 release.

Alternative resolution would be to switch to New Moon branding (i.e. only dropping `ac_add_options --enable-official-branding`) and change attribute name and such.

/cc @rnhmjoj @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36917
base-commit: 50fdcd414edf4a40e12f91ce4f8a1b73d45eb215
