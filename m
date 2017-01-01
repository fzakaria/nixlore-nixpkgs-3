From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Sun, 01 Jan 2017 19:01:05 +0000
Message-ID: <21566.c269914865@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269914865
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One side effect I just noticed. Without this PR, hostnamectl prints

```
Static hostname: n/a
Transient hostname: the_hostname
...
```

and if I run ```sudo hostname foo```, that "Transient hostname" line gets updated. As expected.

With this PR, only the "Static hostname" line is shown. (I guess that's fine, now that it includes the proper hostname.) BUT, there is no "Transient hostname" line, even after ```sudo hostname foo```. That surprised me.

cc @edolstra
