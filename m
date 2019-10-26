From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sat, 26 Oct 2019 14:25:08 +0000
Message-ID: <55945.c546607633@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-546607633
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pycurl tests are now reproducibly failing here with this error:
```
=================================== FAILURES ===================================
___________________ CaCertsTest.test_request_with_verifypeer ___________________

self = <tests.cadata_test.CaCertsTest testMethod=test_request_with_verifypeer>

    @util.only_ssl_backends('openssl')
    def test_request_with_verifypeer(self):
        with open(os.path.join(os.path.dirname(__file__), 'certs', 'ca.crt'), 'rb') as stream:
            cadata = stream.read().decode('ASCII')
        self.curl.setopt(pycurl.URL, 'https://localhost:8384/success')
        sio = util.BytesIO()
        self.curl.set_ca_certs(cadata)
        self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
        # self signed certificate, but ca cert should be loaded
        self.curl.setopt(pycurl.SSL_VERIFYPEER, 1)
>       self.curl.perform()
E       pycurl.error: (60, 'SSL certificate problem: unable to get local issuer certificate')

tests/cadata_test.py:31: error
----------------------------- Captured stderr call -----------------------------
Exception in thread Thread-1:
Traceback (most recent call last):
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/threading.py", line 926, in _bootstrap_inner
    self.run()
  File "/tmp/nix-build-python3.7-pycurl-7.43.0.3.drv-0/pycurl-7.43.0.3/tests/runwsgi.py", line 67, in run
    bottle.run(self.app, server=self.server, quiet=True)
  File "/nix/store/31x1b2x2qyy918bhvkqfi8z4hid9ifdx-python3.7-bottle-0.12.16/lib/python3.7/site-packages/bottle.py", line 3129, in run
    server.run(app)
  File "/tmp/nix-build-python3.7-pycurl-7.43.0.3.drv-0/pycurl-7.43.0.3/tests/runwsgi.py", line 34, in run
    self.srv = self.make_server(handler)
  File "/tmp/nix-build-python3.7-pycurl-7.43.0.3.drv-0/pycurl-7.43.0.3/tests/runwsgi.py", line 24, in make_server
    srv = make_server(self.host, self.port, handler, **self.options)
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/wsgiref/simple_server.py", line 153, in make_server
    server = server_class((host, port), handler_class)
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/socketserver.py", line 452, in __init__
    self.server_bind()
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/wsgiref/simple_server.py", line 50, in server_bind
    HTTPServer.server_bind(self)
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/http/server.py", line 137, in server_bind
    socketserver.TCPServer.server_bind(self)
  File "/nix/store/zqr5sy6dxnas41s0axyhhvlqnhwj0ywk-python3-3.7.5/lib/python3.7/socketserver.py", line 466, in server_bind
    self.socket.bind(self.server_address)
OSError: [Errno 98] Address already in use
```
