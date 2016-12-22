From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 22:54:12 +0000
Message-ID: <21345.c268908841@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268908841
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented this idea in https://github.com/abbradar/nixpkgs/commit/dc17b9b4b01f8be2fa7ac62b675be4e4ddab1e29. This is not ideal (`/share` contains everything from `paths`, not just from `unwrapped`) but close to what I envisioned. You can compare:

`nix-build -A kde5.okular`

and

`nix-build -E 'with import <nixpkgs> {}; kde5.kdeWrapper (with kde5; [ okular konsole ])'`

Notice that in second case there won't be an extra symlink layer.

EDIT: Also notice that `kdeWrapper kde5.okular == kde5.okular`.
