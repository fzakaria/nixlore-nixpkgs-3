From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_meson:_0.51.2_=E2=86=92_0.52.1?=
Date: Tue, 26 Nov 2019 01:46:37 +0000
Message-ID: <70650.c558421025@nixpkgs.nixlore.dev>
In-Reply-To: <70650@nixpkgs.nixlore.dev>
References: <70650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70650#issuecomment-558421025
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI @matthewbauer @dtzWill @Ericson2314 

This release is important for static linking because as per https://mesonbuild.com/Release-notes-for-0-52-0.html

* `link_whole`: of static libraries. In the example below, lib2 used to miss symbols from lib1 and was unusable.

I'm encountering this with gtk, where the gdk `.a` lacks `gdk_x11` functions.
