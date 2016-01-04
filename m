From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_This_fixes_bug_#10825_for_hexchat._Hexchat_load?= =?utf-8?q?s_enchant_library_at_=E2=80=A6?=
Date: Mon, 04 Jan 2016 19:40:33 +0000
Message-ID: <12082.c168780681@nixpkgs.nixlore.dev>
In-Reply-To: <12082@nixpkgs.nixlore.dev>
References: <12082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12082#issuecomment-168780681
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot build xchat locally:
```
gcc -DHAVE_CONFIG_H -I. -I../.. -I/nix/store/6qbv9vdygxwzwhcbw1kimd76vhl6hiv6-glib-2.46.2/include/glib-2.0 -I/nix/store/6qbv9vdygxwzwhcbw1kimd76vhl6hi
v6-glib-2.46.2/lib/glib-2.0/include    -g -O2 -Wall -pipe -Wno-pointer-sign -funsigned-char  -c -o cfgfiles.o cfgfiles.c
In file included from xchat.h:3:0,
                 from cfgfiles.c:27:
/nix/store/6qbv9vdygxwzwhcbw1kimd76vhl6hiv6-glib-2.46.2/include/glib-2.0/glib/gslist.h:29:2: error: #error "Only <glib.h> can be included directly."
 #error "Only <glib.h> can be included directly."
  ^
```
While hexchat builds fine.

Also please for the commit message use something like this according to our policy: `hexchat: fix enchant dependency usage at runtime`
