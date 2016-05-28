From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 12:20:52 +0000
Message-ID: <15556.c222305807@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222305807
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbittorrent should be linking to libQt5Widgets if necessary instead of trying to dlopen it from an absolute path. If it cannot be patched to do so, then it should be patched to not dlopen an absolute path and wrapped to prefix LD_LIBRARY_PATH.
