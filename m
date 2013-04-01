From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighttpd: bump to version 1.4.32
Date: Mon, 01 Apr 2013 12:56:34 +0000
Message-ID: <435.c15714303@nixpkgs.nixlore.dev>
In-Reply-To: <435@nixpkgs.nixlore.dev>
References: <435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435#issuecomment-15714303
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it a bit closer. "file" seems to be used to do some "clever" library compatibility check in configure script. And "which" is used to look for svnversion and git to build a version stamp.

I didn't follow the whole logic behind using "file" in the configure script. It is complex. I've never seen the point in doing a compilers job at configure time, but that is another story. And the correct version string ends up in the binary even without "which".

But I could of course add them (and patch configure to not look for /usr/bin/file).

But what about ldconfig? How is that handled on NixOS? Simply by not having it in the PATH of builders? :-)
