From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update-users-groups.pl creates duplicate uids
Date: Wed, 23 Mar 2016 10:44:07 +0000
Message-ID: <14148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14148
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:
- set `mutableUsers` to `false`
- rebuild system with two users that don't have uid specified
- rebuild system by specifying uid of the first user to match the generated uid of the second user

They will now share the uid.

Expected behavior: error should be raised

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14148
