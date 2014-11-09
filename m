From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node: fix builds similar to sqlite3 where modules are bundled
Date: Sun, 09 Nov 2014 15:28:11 +0000
Message-ID: <4850.c62306926@nixpkgs.nixlore.dev>
In-Reply-To: <4850@nixpkgs.nixlore.dev>
References: <4850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4850#issuecomment-62306926
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, forget about performance, we should do this sooner or later anyway, but you don't need to repackage the source after you've extracted it, and you can reuse unpack phase for unpacking, and then also reuse patchPhase, where you should put shebang patching.
