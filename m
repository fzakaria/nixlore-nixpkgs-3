From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sylkserver: init at 5.2.0
Date: Mon, 20 May 2019 17:01:02 +0000
Message-ID: <61756.c494070255@nixpkgs.nixlore.dev>
In-Reply-To: <61756@nixpkgs.nixlore.dev>
References: <61756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61756#issuecomment-494070255
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently blocked on the following issue:
```
$ ./result/bin/sylk-server --runtime-dir=$PWD --no-fork
Traceback (most recent call last):
  File "/nix/store/9vlnmgwm912mdwv0bb1h0bk578k9dfw4-sylkserver-5.2.0/bin/.sylk-server-wrapped", line 76, in <module>
    from sylk.server import SylkServer, ServerConfig
  File "/nix/store/9vlnmgwm912mdwv0bb1h0bk578k9dfw4-sylkserver-5.2.0/lib/python2.7/site-packages/sylk/server.py", line 13, in <module>
    from sipsimple.account import Account, BonjourAccount, AccountManager
  File "/nix/store/sassdfqgry4jd6xawm6rs1f0rd0jcmf8-python2.7-sipsimple-3.1.1/lib/python2.7/site-packages/sipsimple/account/__init__.py", line 20, in <module>
    from gnutls.interfaces.twisted import X509Credentials
  File "/nix/store/1jf2jqcimrh6mwxpv43habpv4rchyvm9-python2.7-python-gnutls-3.1.2/lib/python2.7/site-packages/gnutls/interfaces/twisted/__init__.py", line 8, in <module>
    from twisted.python import failure
  File "/nix/store/q5ffyir8ai4bzmdfhh3yrbfylzfzhvgj-python2.7-python-application-2.0.2/lib/python2.7/site-packages/application/log/extensions/twisted/twisted.py", line 14, in <module>
    import twisted
TypeError: expected string or buffer
```
