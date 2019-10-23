From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 11:17:42 +0000
Message-ID: <71291.c545394970@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-545394970
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated the PR according to both @aszlig and @flokli remarks.

The test fails with:

```
letsencrypt# [   55.767541] mzplx3xcy4g0qv1i60416swxb6bx3g4k-unit-script-pebble-start[437]: 2019/10/23 11:01:46 http: TLS handshake error from 192.168.1.4:56988: local error: tls: bad record MAC
webserver# [   28.167422] simp_le[924]: Traceback (most recent call last):
webserver# [   28.168924] simp_le[924]:   File "/nix/store/84r6h04cxn5yqd7za82d494rkr24rx91-python3.7-urllib3-1.24.3/lib/python3.7/site-packages/urllib3/contrib/pyopenssl.py", line 456, in wrap_socket
webserver# [   28.178282] simp_le[924]:     cnx.do_handshake()
webserver# [   28.179704] simp_le[924]:   File "/nix/store/xxg8w24n7nklwc6lcldvc3j7xwv4bfmr-python3.7-pyOpenSSL-19.0.0/lib/python3.7/site-packages/OpenSSL/SSL.py", line 1915, in do_handshake
webserver# [   28.191301] simp_le[924]:     self._raise_ssl_error(self._ssl, result)
webserver# [   28.193736] simp_le[924]:   File "/nix/store/xxg8w24n7nklwc6lcldvc3j7xwv4bfmr-python3.7-pyOpenSSL-19.0.0/lib/python3.7/site-packages/OpenSSL/SSL.py", line 1647, in _raise_ssl_error
webserver# [   28.204186] simp_le[924]:     _raise_current_error()
webserver# [   28.206762] simp_le[924]:   File "/nix/store/xxg8w24n7nklwc6lcldvc3j7xwv4bfmr-python3.7-pyOpenSSL-19.0.0/lib/python3.7/site-packages/OpenSSL/_util.py", line 54, in exception_from_error_queue
webserver# [   28.218327] simp_le[924]:     raise exception_type(errors)
webserver# [   28.222950] simp_le[924]: OpenSSL.SSL.Error: [('SSL routines', 'tls_process_server_certificate', 'certificate verify failed')]

```

I'm a bit puzzled by the `bad record MAC`.

I thought the error could come from Python's URLlib3 ssl implementation not properly handling the certificates paths. That said, after digging into its source code, it does seems to look at the right place: https://github.com/pyca/pyopenssl/blob/master/src/OpenSSL/SSL.py#L234

I'll have a further look later tonight.
