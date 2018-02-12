From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_fwupd:_1.0.1_=E2=86=92_1.0.4?=
Date: Mon, 12 Feb 2018 02:23:20 +0000
Message-ID: <32751.c364815265@nixpkgs.nixlore.dev>
In-Reply-To: <32751@nixpkgs.nixlore.dev>
References: <32751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32751#issuecomment-364815265
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need `shared_mime_info`, something like this in preFixup: `gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared_mime_info}/share")`.

That seems to fix problems parsing the remotes' XML! Woo. But nothing seems to happen when I request the updates are performed/applied.
