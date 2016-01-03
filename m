From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: make unrar support optional, and bump to latest version
Date: Sun, 03 Jan 2016 07:49:34 +0000
Message-ID: <12098.c168475453@nixpkgs.nixlore.dev>
In-Reply-To: <12098@nixpkgs.nixlore.dev>
References: <12098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12098#issuecomment-168475453
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nckx I have tested both version and they work fine (one can read rar files, the other can't).

@vcunat Calibre links directly to the unrar _library_, and does not use the executable. At the moment, we don't package the unrar library (it's just a `make lib` away though).  But then you'd need to patch calibre even more (it builds unrar together with a python module).  It's doable, but seems a lot of work for a configuration that we do not have as a default, and that upstream is even less likely to support.  However this might make more sense if we find a free replacement for unrar.
