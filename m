From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modules: Add a way to forward submodules definitions to the parent.
Date: Mon, 30 Oct 2017 18:21:52 +0000
Message-ID: <30991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30991
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change is made to fill a gap in the module system, which is the ability to forward the content of a submodule option to the parent module system.

The motivation for this change comes from  the last rewrite of the httpd services that I made (not commited), which are extending the `extraConfig` of `httpd`, by re-defining the merge logic.

This change avoid the merge logic duplication by forwarding the definitions of the submodules to the parent module.  Thus, the merge logic does not have to be manually written to merge the content of the different submodules in the parent module.  More over, this modification takes the option definition before they are being processed by the merge & apply functions, which prevent issues in case of non-re-entrant merge functions.

###### Things done

- Built on platform
   - [x] NixOS
- [x] Tested via library tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30991
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
