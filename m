From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Sat, 28 Nov 2020 16:41:11 +0000
Message-ID: <84989.c735253945@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#issuecomment-735253945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 84989` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.limnoria
- python38Packages.limnoria

Maybe disable the tests for darwin:
```
======================================================================
ERROR: testFeaturedSome (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testProfile (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testProfileSnarfer (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testProfileSnarferNoWebfinger (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testProfileUnknown (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testProfileUrlSnarfer (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testSnarferType (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatus (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatusAttachment (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatusError (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatusUrlSnarfer (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatusUrlSnarferDisabled (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatusUrlSnarferErrors (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testStatuses (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Fediverse/test.py", line 72, in setUp
    super().setUp()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 489, in setUp
    PluginTestCase.setUp(self)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 269, in setUp
    plugin.loadPluginClass(self.irc, module)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/plugin.py", line 151, in loadPluginClass
    cb = module.Class(irc)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/utils/python.py", line 102, in __init__
    original__init__(self, *args, **kwargs)
  File "./plugins/Fediverse/plugin.py", line 125, in __init__
    self._startHttp()
  File "./plugins/Fediverse/plugin.py", line 139, in _startHttp
    httpserver.hook("fediverse", callback)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 491, in hook
    startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testChannelPage (Aka.test.AkaWebUITestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Aka/test.py", line 305, in setUp
    httpserver.startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testGlobalPage (Aka.test.AkaWebUITestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Aka/test.py", line 305, in setUp
    httpserver.startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
ERROR: testToggleWebEnable (Aka.test.AkaWebUITestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "./plugins/Aka/test.py", line 305, in setUp
    httpserver.startServer()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 471, in startServer
    server = SupyHTTPServer(address, protocol, SupyHTTPRequestHandler)
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 420, in __init__
    HTTPServer.__init__(self, address, callback)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/httpserver.py", line 427, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/http/server.py", line 138, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
PermissionError: [Errno 1] Operation not permitted

======================================================================
FAIL: testSearchtodo (Todo.test.TodoTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Todo/test.py", line 113, in testSearchtodo
    self.assertRegexp('todo search --regexp m/task/',
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 414, in assertRegexp
    self.assertTrue(re.search(regexp, m.args[1], flags),
AssertionError: None is not true : 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' does not match '#1: task number one and #2: task number two is much longer than task number...'

======================================================================
FAIL: testCpu (Status.test.StatusTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Status/test.py", line 47, in testCpu
    self.assertTrue('B' in m.args[1] or 'KB' in m.args[1] or
AssertionError: False is not true : No memory string on supported platform.

======================================================================
FAIL: testGpgAuth (GPG.test.GPGTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/GPG/test.py", line 135, in testGpgAuth
    self.assertResponse('gpg signing auth http://foo.bar/baz.gpg',
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: Signature or token not found.' != 'You are now authenticated as spam.'
- Error: Signature or token not found.
+ You are now authenticated as spam.
 : 'You are now authenticated as spam.' != 'Error: Signature or token not found.'

======================================================================
FAIL: testLast (Misc.test.MiscTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Misc/test.py", line 172, in testLast
    self.assertRegexp(r'last --regexp m/\s+/', r'last --without foo')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 414, in assertRegexp
    self.assertTrue(re.search(regexp, m.args[1], flags),
AssertionError: None is not true : 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' does not match 'last --without foo'

======================================================================
FAIL: testDunnoSearch (Dunno.test.DunnoTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Dunno/test.py", line 51, in testDunnoSearch
    self.assertRegexp('dunno search --regexp m/foo/', r'1 found')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 414, in assertRegexp
    self.assertTrue(re.search(regexp, m.args[1], flags),
AssertionError: None is not true : 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' does not match '1 found'

======================================================================
FAIL: testFeaturedNone (Fediverse.test.NetworklessFediverseTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Fediverse/test.py", line 169, in testFeaturedNone
    self.assertResponse(
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' != 'No featured statuses.'
- Error: PicklingError: args[0] from __newobj__ args has the wrong class
+ No featured statuses.
 : 'No featured statuses.' != 'Error: PicklingError: args[0] from __newobj__ args has the wrong class'

======================================================================
FAIL: testRe (String.test.StringTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/String/test.py", line 115, in testRe
    self.assertResponse('re "m/system time/" [status cpu]', 'system time')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' != 'system time'
- Error: PicklingError: args[0] from __newobj__ args has the wrong class
+ system time
 : 'system time' != 'Error: PicklingError: args[0] from __newobj__ args has the wrong class'

======================================================================
FAIL: testReBug850931 (String.test.StringTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/String/test.py", line 133, in testReBug850931
    self.assertResponse(r're s/\b(\w+)\b/\1./g foo bar baz',
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' != 'foo. bar. baz.'
- Error: PicklingError: args[0] from __newobj__ args has the wrong class
+ foo. bar. baz.
 : 'foo. bar. baz.' != 'Error: PicklingError: args[0] from __newobj__ args has the wrong class'

======================================================================
FAIL: testReWorksWithJustCaret (String.test.StringTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/String/test.py", line 127, in testReWorksWithJustCaret
    self.assertResponse('re s/^/foo/ bar', 'foobar')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' != 'foobar'
- Error: PicklingError: args[0] from __newobj__ args has the wrong class
+ foobar
 : 'foobar' != 'Error: PicklingError: args[0] from __newobj__ args has the wrong class'

======================================================================
FAIL: testActionReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 155, in testActionReplace
    self.assertIn('meant to say: * %s wakes' % self.nick, str(m))
AssertionError: 'meant to say: * test wakes' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testAllFlagsReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 88, in testAllFlagsReplace
    self.assertIn('horrible, horrible crimes', str(m))
AssertionError: 'horrible, horrible crimes' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testBoldReplacement (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 115, in testBoldReplacement
    self.assertIn('\x02H\x02aha', str(m))
AssertionError: '\x02H\x02aha' not found in 'PRIVMSG #test :ghost: Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testCaseInsensitiveReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 58, in testCaseInsensitiveReplace
    self.assertIn('eliens', str(m))
AssertionError: 'eliens' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testCaseNormalizationInRead (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 172, in testCaseNormalizationInRead
    self.assertIn('what a hilarious bug', str(m))
AssertionError: 'what a hilarious bug' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testCaseNormalizationInReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 178, in testCaseNormalizationInReplace
    self.assertIn('Segmentation fault (core dumped)', str(m))
AssertionError: 'Segmentation fault (core dumped)' not found in 'PRIVMSG #Test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testExplicitOtherReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 105, in testExplicitOtherReplace
    self.assertIn('pouch', str(m))
AssertionError: 'pouch' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testGlobalCaseInsensitiveReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 74, in testGlobalCaseInsensitiveReplace
    self.assertIn('ebbe', str(m))
AssertionError: 'ebbe' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testGlobalReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 68, in testGlobalReplace
    self.assertIn('AAee eeAe e b', str(m))
AssertionError: 'AAee eeAe e b' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testIgnoreTextAfterTrailingSeparator (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 213, in testIgnoreTextAfterTrailingSeparator
    self.assertIn('see you later', str(m))
AssertionError: 'see you later' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testMissingTrailingSeparator (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 194, in testMissingTrailingSeparator
    self.assertIn('hello everyone', str(m))
AssertionError: 'hello everyone' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testNonSlashSeparator (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 132, in testNonSlashSeparator
    self.assertIn('developers', str(m))
AssertionError: 'developers' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testOnlySelfReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 81, in testOnlySelfReplace
    self.assertIn('kind machines', str(m))
AssertionError: 'kind machines' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testOtherPersonActionReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 162, in testOtherPersonActionReplace
    self.assertIn('thinks %s meant to say: * %s wakes' % (n, n), str(m))
AssertionError: 'thinks blah meant to say: * blah wakes' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testOtherPersonReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 96, in testOtherPersonReplace
    self.assertIn('%s thinks %s meant to say' % (ircutils.nickFromHostmask(self.__class__.other2),
AssertionError: 'ghost thinks blah meant to say' not found in 'PRIVMSG #test :ghost: Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testReDoSTimeout (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 187, in testReDoSTimeout
    self.assertIn('timed out', str(m))
AssertionError: 'timed out' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testSimpleReplace (SedRegex.test.SedRegexTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/SedRegex/test.py", line 52, in testSimpleReplace
    self.assertIn('Abcd testefgh', str(m))
AssertionError: 'Abcd testefgh' not found in 'PRIVMSG #test :Error: _pickle.PicklingError: args[0] from __newobj__ args has the wrong class\r\n'

======================================================================
FAIL: testHistsearch (Aka.test.AkaChannelTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Aka/test.py", line 67, in testHistsearch
    self.assertResponse('histsearch .*', '@echo foo')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 402, in assertResponse
    self.assertEqual(m.args[1], expectedResponse,
AssertionError: 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' != '@echo foo'
- Error: PicklingError: args[0] from __newobj__ args has the wrong class
+ @echo foo
 : '@echo foo' != 'Error: PicklingError: args[0] from __newobj__ args has the wrong class'

======================================================================
FAIL: testSearch (Note.test.NoteTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 214, in runTest
    originalRunTest()
  File "./plugins/Note/test.py", line 81, in testSearch
    self.assertRegexp('note search --regexp m/1,2/', r'#2')
  File "/nix/store/b9i57lsl67m5yran01w8a0dl7146k135-python3.8-limnoria-2020.10.10/lib/python3.8/site-packages/supybot/test.py", line 414, in assertRegexp
    self.assertTrue(re.search(regexp, m.args[1], flags),
AssertionError: None is not true : 'Error: PicklingError: args[0] from __newobj__ args has the wrong class' does not match '#2'

----------------------------------------------------------------------
Ran 1009 tests in 258.095s

FAILED (failures=28, errors=17, skipped=14)
```
