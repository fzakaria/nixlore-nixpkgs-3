From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 14:14:15 +0000
Message-ID: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`role_post` is meant for cross compilation, eg. `CC_FOR_BUILD` and
`CC_FOR_TARGET`. There's no such concept for `GETTEXTDATADIRS`.

In particular we hit this with `cantarell-fonts`, where only
`GETTEXTDATADIRS_FOR_BUILD` is defined due to empty buildInputs.

see https://github.com/NixOS/nixpkgs/issues/50855

cc @Ericson2314 as this was introduced in https://github.com/NixOS/nixpkgs/commit/2110c0bd3009279ceec291f07bfbf063cb5ba6a0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50881
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
