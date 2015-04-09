From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: allow choosing gtk2 or gtk3
Date: Thu, 09 Apr 2015 16:12:45 +0000
Message-ID: <7294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7294
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometime recently, the nixpkgs emacs was switched from GTK-2 to GTK-3. I don't think this was intentional: we were setting `--with-x-toolkit=gtk`, which selects the "best" GTK available. The only explicit dependency on GTK was for GTK-2, but I think another dependency started propagating GTK-3. We should allow explicitly choosing the GTK version because of issues in nixpkgs like #5053. I have left the default at GTK-3 for now, in case this change was intentional.

/cc maintainers: @chaoflow @lovek323 @the-kenny @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7294
base-commit: 208400cb3e75892595906e1f87c23405305843d0
