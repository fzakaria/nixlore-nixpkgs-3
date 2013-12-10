From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add webkitgtk-2.2.3
Date: Tue, 10 Dec 2013 10:47:12 +0000
Message-ID: <1332.c30215601@nixpkgs.nixlore.dev>
In-Reply-To: <1332@nixpkgs.nixlore.dev>
References: <1332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1332#issuecomment-30215601
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, let's have this without splitting harfbuzz now. Such refactoring can be done later.

A few questions there:
- Do you know why libsoup is frozen on 2.38.1 by default? I would think we normally take the latest stable as default, and if some packages can't handle it, they have some older, say `libsoup_2_38` attribute (temporarily, until upstream updates them). b040814679 @garbas?
- It's a very big thing to build -- do you know about any risk in enabling parallel build?
- Just curious: any plans in switching other packages to using this newer webkitgtk?
