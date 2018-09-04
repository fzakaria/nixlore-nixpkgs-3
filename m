From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Tue, 04 Sep 2018 15:32:19 +0000
Message-ID: <45799.c418413113@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-418413113
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.  So I fixed decompress, but digestif fails because it has a `#directory "pkg"` directive before `#use "topfind"`.  This intentionally doesn't get patched because there could be a topfind in the new directory that would take precedence.  So I'll have to fix packages like this individually I guess...
