From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Mon, 09 Dec 2019 20:25:30 +0000
Message-ID: <74619.c563421617@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-563421617
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be demonstrated even more easily, actually.

```
nix-shell -p python2.pkgs.zope_interface --run 'python -c "import zope.interface"'
```

This works until https://github.com/NixOS/nixpkgs/commit/90be4c2c7875c9487508d95b5c638d97e2903ada and then is broken.
