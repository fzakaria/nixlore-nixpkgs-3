From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Python: several fixes (2)
Date: Thu, 07 Sep 2017 00:44:51 +0000
Message-ID: <29009.c327650391@nixpkgs.nixlore.dev>
In-Reply-To: <29009@nixpkgs.nixlore.dev>
References: <29009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29009#issuecomment-327650391
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have forgotten to add secretstorage as a propagatedBuildInput of the python keyring package, could you add it please ?
```
nix-shell -I ~/nixpkgs2 -p python2Packages.keyring --run "python"                                                                                          
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 6.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import keyring
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/__init__.py", line 6, in <module>
    from .core import (set_keyring, get_keyring, set_password, get_password,
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/core.py", line 185, in <module>
    init_backend()
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/core.py", line 69, in init_backend
    load_config()
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/core.py", line 139, in load_config
    return load_keyring(keyring_name)
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/core.py", line 109, in load_keyring
    class_.priority
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/util/properties.py", line 22, in __get__
    return self.fget.__get__(None, owner)()
  File "/nix/store/8waaccq38z6a4jaljdz57wpmzjan0lc9-python2.7-keyring-8.4.1/lib/python2.7/site-packages/keyring/backends/SecretService.py", line 25, in priority
    raise RuntimeError("SecretStorage required")
RuntimeError: SecretStorage required
```
while
```
nix-shell -I ~/nixpkgs2 -p python2Packages.keyring -p python2Packages.secretstorage --run "python"                                                               02:42:18 
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 6.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import keyring
>>>
```
works fine.
