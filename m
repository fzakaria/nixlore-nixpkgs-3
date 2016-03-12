From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox can't start due to missing libGL.so.1
Date: Sat, 12 Mar 2016 17:36:06 +0000
Message-ID: <13859.c195778951@nixpkgs.nixlore.dev>
In-Reply-To: <13859@nixpkgs.nixlore.dev>
References: <13859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13859#issuecomment-195778951
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is, that dropbox ships with its own pyqt, which also depends on libGL:

```
$ ldd /nix/...../opt/dropbox/PyQT5.QtWidgets.so
...
libGL.so.1 => /run/opengl-driver/lib/libGL.so.1 (0x00007ffff642a000)
...
```

I'll try to build dropbox against our own pyqt...
