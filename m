From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.4.6 -> 2.6.1
Date: Sat, 18 Oct 2014 05:37:59 +0000
Message-ID: <4544.c59600025@nixpkgs.nixlore.dev>
In-Reply-To: <4544@nixpkgs.nixlore.dev>
References: <4544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4544#issuecomment-59600025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set `webkitgtk` to version 2.6.1 is not a good idea.
there may be some confusion with webkit API and gtk version:
- `webkitgtk2` is for gtk2 applications, only has webkit1 API.
- `webkitgtk` is for gtk3 applications,  supports both webkit1 and webkit2 API.

now we add version 2.6.1, it can only build for gtk3 with webkit2 API, and not work with any exists applications (notable gnome) in nixpkgs.
that's why i just introduce it as webkitgtk_2_6 in my PR #4511.

if you like `webkitgtk-4`, please also set `webkitgtk-3` to version 2.4.6.
