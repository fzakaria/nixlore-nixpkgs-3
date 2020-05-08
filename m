From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: 1.16.1 -> 1.17.0
Date: Fri, 08 May 2020 20:21:46 +0000
Message-ID: <87238.c626002007@nixpkgs.nixlore.dev>
In-Reply-To: <87238@nixpkgs.nixlore.dev>
References: <87238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87238#issuecomment-626002007
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build errors are indeed relatable to the mupdf-update. 
This update of `mupdf` brings a [huge change of the (internal) API](http://git.ghostscript.com/?p=mupdf.git;a=commitdiff;h=272931396c2f472e0ec4d8c82f9699b35a167cde), thereby breaking the depending packages. Updates of these packages should be synchronized with this PR as soon as they are available from upstream.

Upstream issues:
- [x] https://repo.or.cz/llpp.git/commit/77a0f680be07d6ca61ae3b5d242a681c6bf3f436  fixed, but not yet released
- [x] https://github.com/pymupdf/PyMuPDF/issues/503
- [x] https://git.pwmt.org/pwmt/zathura-pdf-mupdf/-/issues/11 fixed, but not yet released
- [X] termpdfpy will auto-fix with PyMuPDF being updated
