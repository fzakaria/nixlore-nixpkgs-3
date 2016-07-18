From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator unusable
Date: Mon, 18 Jul 2016 14:55:50 +0000
Message-ID: <17057.c233353381@nixpkgs.nixlore.dev>
In-Reply-To: <17057@nixpkgs.nixlore.dev>
References: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057#issuecomment-233353381
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QGtkStyle errors can be worked around like this:

```
$ LD_LIBRARY_PATH=$(nix-build --no-out-link -A gtk2.out)/lib ./result/bin/qtcreator 
```

With the above command, at least the menus have text again. But still segfault.
