From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] New package: lxqt 0.7
Date: Sun, 18 Jan 2015 19:53:44 +0000
Message-ID: <4347.c70422770@nixpkgs.nixlore.dev>
In-Reply-To: <4347@nixpkgs.nixlore.dev>
References: <4347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4347#issuecomment-70422770
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm afraid I have no idea about chroot builds or why it might break them... 

> It doesn't use a single macro definition for that but hardcodes that in multiple places?

When calling ./configure on Qt (both 4 and 5), it accepts an option for where the XDG directory is (default is /etc/xdg).  This is then hard-coded into a .h header file, and QSettings uses that (indirectly).
