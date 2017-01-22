From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME should probably add gtk to systemPackages, or else hicolor icons are missing
Date: Sun, 22 Jan 2017 21:50:42 +0000
Message-ID: <20874.c274362550@nixpkgs.nixlore.dev>
In-Reply-To: <20874@nixpkgs.nixlore.dev>
References: <20874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20874#issuecomment-274362550
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, for binaries that are exclusively useful during development (building etc.), I was putting such commonly into `.dev`.  In this case it wasn't a good choice due to this consequence; it has been reverted long ago but only for `gtk2` and not `gtk3` (aa0fa193734a).

It would be best to have it refer to the binary explicitly, but you don't know *when* the cache would be needed &ndash; so it's generated whenever that binary can be found.  (People using pure KDE+Qt probably wouldn't like that rebuilding their system requires GTK and generates GTK-specific cache.)
