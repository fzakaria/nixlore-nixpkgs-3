From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isso: module & init at 0.9.10 WIP
Date: Sun, 17 Jul 2016 04:27:21 +0000
Message-ID: <13587.c233164545@nixpkgs.nixlore.dev>
In-Reply-To: <13587@nixpkgs.nixlore.dev>
References: <13587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13587#issuecomment-233164545
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would like to use isso on nixos, so i tested this PR:

https://github.com/davidak/nixos-config/blob/d1fcef16470c567245fcb480c55f980b59bfc208/binary/configuration.nix#L129

it got installed, configuration got created and the service started, but with errors.
```
Traceback (most recent call last):
  File "/nix/store/iihfxv3fi5i2z8arsr8b1kgp2q399x6f-python2.7-isso-0.9.10/bin/.isso-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/iihfxv3fi5i2z8arsr8b1kgp2q399x6f-python2.7-isso-0.9.10/lib/python2.7/site-packages/isso/__init__.py", line 271, in main
    wsgi.SocketHTTPServer(sock, make_app(conf)).serve_forever()
  File "/nix/store/iihfxv3fi5i2z8arsr8b1kgp2q399x6f-python2.7-isso-0.9.10/lib/python2.7/site-packages/isso/wsgi.py", line 203, in __init__
    HTTPServer.__init__(self, sock, SocketWSGIRequestHandler)
  File "/nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/lib/python2.7/SocketServer.py", line 420, in __init__
    self.server_bind()
  File "/nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/lib/python2.7/BaseHTTPServer.py", line 110, in server_bind
    self.server_name = socket.getfqdn(host)
  File "/nix/store/awbf3jh262m1k16hxgbgngdmxv66gd79-python-2.7.11/lib/python2.7/socket.py", line 141, in getfqdn
    hostname, aliases, ipaddrs = gethostbyaddr(name)
TypeError: must be string without null bytes, not str
```
that might be related to https://github.com/NixOS/nixpkgs/issues/1248 but it also don't work with a workaround.
