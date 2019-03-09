From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run can't run digikam
Date: Sat, 09 Mar 2019 16:55:12 +0000
Message-ID: <57127.c471200167@nixpkgs.nixlore.dev>
In-Reply-To: <57127@nixpkgs.nixlore.dev>
References: <57127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57127#issuecomment-471200167
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't decided yet. Common libraries currently not available to appimage-run should be added to the list, but I think unreasonable libraries that are only used by a single application shouldn't be added.

Anything in https://github.com/AppImage/pkg2appimage/blob/master/excludelist should be okay to add, which would include `libgpg-error.so.0`.

Oh right, I noticed that a while ago, and then forgot to fix it.
