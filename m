From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_loads_en?= =?utf-8?q?chant_library_at_=E2=80=A6?=
Date: Sat, 02 Jan 2016 07:14:40 +0000
Message-ID: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves this bug for hexchat and xchat #10825 

hexchat and xchat try to load the enchant library at runtime
https://github.com/hexchat/hexchat/blob/master/src/fe-gtk/sexy-spell-entry.c#L157-L205

this patch creates a wrapper so they can actually find and use it for spell checking

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12082
base-commit: a133ef9a0c866479d1b420549d4ce633e7b6f337
