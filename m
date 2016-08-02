From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dnscrypt-proxy service: auto-updated resolver list
Date: Tue, 02 Aug 2016 08:41:56 +0000
Message-ID: <17445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17445
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updating the resolver list manually is a waste of time.
###### Things done

Tested in a VM. Works as expected.

---

This removes the abillity to specify a resolver list.  Instead, we always use the upstream resolver list.  This list is then updated (and verified) periodically, to ensure that we're always using a valid server list.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17445
base-commit: 8a31e0d2263bd08a9533a17189d593c7c9d47054
