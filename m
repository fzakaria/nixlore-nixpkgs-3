From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.mlflow: init at 1.4.0
Date: Wed, 04 Dec 2019 17:48:41 +0000
Message-ID: <74091.c561762520@nixpkgs.nixlore.dev>
In-Reply-To: <74091@nixpkgs.nixlore.dev>
References: <74091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74091#issuecomment-561762520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should work.... as it will load all transitive dependencies into a different env derivation:

```
$ nix-shell -p "with import ./. {}; python37.withPackages (ps: with ps; [ requests ])"

[nix-shell:/home/jon/projects/nixpkgs]$ echo $PYTHONPATH


[nix-shell:/home/jon/projects/nixpkgs]$ python
Python 3.7.5 (default, Oct 14 2019, 23:08:55)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys
>>> print(sys.path)
['', '/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python37.zip', '/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7', '/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7/lib-dynload', '/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib/python3.7/site-packages', '/nix/store/2hfkdy309kzfmnm8qksm5ms12i40qji1-python3-3.7.5-env/lib/python3.7/site-packages']
>>>
KeyboardInterrupt
>>>

[nix-shell:/home/jon/projects/nixpkgs]$ ls /nix/store/2hfkdy309kzfmnm8qksm5ms12i40qji1-python3-3.7.5-env/lib/python3.7/site-packages
__pycache__                                    cffi                     cryptography                OpenSSL                   pyasn1-0.4.8.dist-info      pyparsing-2.4.5.dist-info  requests                   six.py           urllib3-1.25.7.dist-info
_cffi_backend.cpython-37m-x86_64-linux-gnu.so  cffi-1.13.2.dist-info    cryptography-2.8.dist-info  packaging                 pycparser                   pyparsing.py               requests-2.22.0.dist-info  socks.py
certifi                                        chardet                  idna                        packaging-19.2.dist-info  pycparser-2.19.dist-info    PySocks-1.7.0.dist-info    sitecustomize.py           sockshandler.py
certifi-2019.9.11.dist-info                    chardet-3.0.4.dist-info  idna-2.8.dist-info          pyasn1                    pyOpenSSL-19.0.0.dist-info  README.txt                 six-1.12.0.dist-info       urllib3
```
