From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapPython suffix vs prefix
Date: Mon, 02 Sep 2013 17:50:22 +0000
Message-ID: <264.c23672299@nixpkgs.nixlore.dev>
In-Reply-To: <264@nixpkgs.nixlore.dev>
References: <264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264#issuecomment-23672299
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @edolstra. I think wrappers should preferably use --set, to catch all dependencies. But if a program can gain some extra features at runtime (if it finds certain programs/modules), the wrapper can use --prefix, which allows extra stuff to be found after the needed dependencies.
