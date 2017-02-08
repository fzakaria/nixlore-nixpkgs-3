From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.5 bytecode caches not working
Date: Wed, 08 Feb 2017 21:51:47 +0000
Message-ID: <22569.c278473266@nixpkgs.nixlore.dev>
In-Reply-To: <22569@nixpkgs.nixlore.dev>
References: <22569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22569#issuecomment-278473266
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh for that comment!  That got me to [this post](http://stackoverflow.com/questions/23775760/how-does-the-python-interpreter-know-when-to-compile-and-update-a-pyc-file) on stackoverflow, which pointed me to [this line](https://github.com/python/cpython/blob/master/Lib/importlib/_bootstrap_external.py#L471) which checks that the timestamp stored in the .pyc is *identical* (not after) the mtime of the .py file.  And since the timestamp isn't set to unix time 0 until after the build, it ends up with the wrong timestamp and refuses to use the cached version.

Since your bug describes the root cause concisely, I'm going to close this and use that ticket for tracking.
