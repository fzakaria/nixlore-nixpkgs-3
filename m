From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Mon, 23 Jan 2017 12:54:24 +0000
Message-ID: <21851.c274480916@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-274480916
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be better if gnome-tweak-tool would explicitly use `python2` and not `python`. Is that somehow configurable? 

(I'm thinking of Arch Linux where `python` already points to python3)

Edit:
```
PYTHON=/usr/bin/python2 ./configure --prefix=/usr --libexecdir=/usr/lib/$pkgname
```

That should do the trick
