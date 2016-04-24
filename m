From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre does not build
Date: Sun, 24 Apr 2016 13:15:24 +0000
Message-ID: <14938.c213954517@nixpkgs.nixlore.dev>
In-Reply-To: <14938@nixpkgs.nixlore.dev>
References: <14938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14938#issuecomment-213954517
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the `pyqt` change is at fault.

I am fairly certain it's the `qmake` changes, because I was able to get by this first failure by adding `qmakeHook` to the build inputs---which provides the file that is otherwise missing, but then causes the configure phase to fail---and adding `dontUseQmakeConfigure` to the attributes, since calibre itself doesn't use qmake, just one of its components.

So now I've moved on to the following failure:

```
####### Building headless QPA plugin #######
Project MESSAGE: This project is using private headers and will therefore be tied to this specific Qt module build version.
Project MESSAGE: Running this project against other versions of the Qt modules may crash at any arbitrary point.
Project MESSAGE: This is not a bug, but a result of using Qt internals. You have been warned!
make: *** No rule to make target '/tmp/nix-build-calibre-2.55.0.drv-0/tmp.UOJEuKWcJ9/lib/libQt5PlatformSupport.a', needed by '/tmp/nix-build-calibre-2.55.0.drv-0/calibre-2.55.0/src/calibre/plugins/libheadless.so'.  Stop.
```
