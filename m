From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnemosyne: 2.3.2 -> 2.6
Date: Wed, 07 Feb 2018 08:06:50 +0000
Message-ID: <32799.c363688343@nixpkgs.nixlore.dev>
In-Reply-To: <32799@nixpkgs.nixlore.dev>
References: <32799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32799#issuecomment-363688343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I didn't express myself very well :)

The current status in master is: Mnemosyne builds fine but doesn't run, at least for me:
```
An unexpected error has occurred.
Please forward the following info to the developers:

Traceback (innermost last):
  File "/nix/store/jh87lab7xyxry771ja996sps7j6glwxj-mnemosyne-2.3.2/bin/.mnemosyne-wrapped", line 192, in <module>
    debug_file=options.debug_file)
  File "/nix/store/jh87lab7xyxry771ja996sps7j6glwxj-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 174, in initialise
    self.register_components()
  File "/nix/store/jh87lab7xyxry771ja996sps7j6glwxj-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/libmnemosyne/__init__.py", line 244, in register_components
    exec("from %s import %s" % (module_name, class_name))
  File "<string>", line 1, in <module>
  File "/nix/store/jh87lab7xyxry771ja996sps7j6glwxj-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/pyqt_ui/qt_web_server.py", line 13, in <module>
    from mnemosyne.web_server.web_server import WebServer
  File "/nix/store/jh87lab7xyxry771ja996sps7j6glwxj-mnemosyne-2.3.2/lib/python2.7/site-packages/mnemosyne/web_server/web_server.py", line 16, in <module>
    from cherrypy import wsgiserver
 ImportError: cannot import name wsgiserver
```
Regarding this PR: Mnemosyne does build AND run. I however wasn't able to make the tests run.

I had another look at the tests and I think we won't be able to enable them:
1. They are not distributed in the tarball.
2. GitHub doesn't provide version tags.
3. GitHub is missing locales etc.
So, we can't use GitHub and therfore we need to diable the tests.

My proposal would be merge this one, since it IS in a working state and I don't see any problem with the disabled tests.

@GrahamcOfBorg build mnemosyne
