From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 21:29:19 +0000
Message-ID: <52956.c450234504@nixpkgs.nixlore.dev>
In-Reply-To: <52956@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#issuecomment-450234504
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to show no collisions:
```
# nix-env -f . -iA pythonPackages.sip pythonPackages.pyqt5
installing 'python2.7-sip-4.19.13'
installing 'python2.7-PyQt-5.11.3'
building '/nix/store/95dxdxa67353zgwsvgm3i3bpqmifxhhi-user-environment.drv'...
created 2230 symlinks in user environment
```

"PyQt5_sip" doesn't have a public attribute so there is no trivial way to cause collisions with it.
