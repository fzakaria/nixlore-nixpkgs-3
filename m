From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Tue, 15 Dec 2015 11:55:10 +0000
Message-ID: <11728.c164741513@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-164741513
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe your logfile says `ImportError: libGL.so.1: cannot open shared object file: No such file or directory`, coming from PyQT. You should be able to fix this, by adding the directory containing your libGL.so.1 to LD_LIBRARY_PATH

ping PyQT maintainers @svanderburg @iyzsong
- why does PyQT unconditionally load libGL (I don't think dropbox ui uses it), can we get this fixed upstream?
- can or should we do anything for nixpkgs users, with no libGL on their LD_LIBRARY_PATH?
