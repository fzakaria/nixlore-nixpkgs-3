From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] valgrind: fix build on darwin
Date: Fri, 14 Dec 2018 09:04:32 +0000
Message-ID: <52014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52014
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

We fixed a race condition in #51505 and #51107. This required running
autoreconfHook to pick up the `coregrind-makefile-race.patch` patch.

Unfortunately this broke darwin's postPatch fixes as autoreconfHook would run
afterwards regenerating the fixed makefiles.

Moving the postPatch fixes to preConfigure should resolve the issue.

I left `postPatch = ""` in to avoid a rebuild on linux.

cc @srhb (if you could trigger an ofborg build on darwin that would be great waiting on trusted users merge atm).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52014
base-commit: 4ccba8b26d97b9352098c96928e58fd9ba0d8027
