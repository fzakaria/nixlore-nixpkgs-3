From: "jgwhite0111" <jgwhite0111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Sun, 19 Apr 2020 14:13:51 +0000
Message-ID: <65482.c616144520@nixpkgs.nixlore.dev>
In-Reply-To: <65482@nixpkgs.nixlore.dev>
References: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482#issuecomment-616144520
X-GitHub-Login: jgwhite0111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If I set the panel background color and the launcher icon, then everything seems to work OK; it looks like the defaults just aren't initialized correctly.

It seems more is broken with the panel when I compare the appearance with screenshots of how themes should look. For instance, no border colour is applied to the panel, which can make it look off.

~~Also, many app icons e.g., Firefox are missing from the generated start menu (even though they appear correctly in the taskbar), so it looks bad to the point of being unusuable for daily use.~~ 

**Fixed by adding `hicolor-icon-theme` derivation as a fallback**. 

Are there any partial fixes for the panel problem? Thanks for any help.
