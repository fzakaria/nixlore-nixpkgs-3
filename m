From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pyqt5: 5.10.1 -> 5.11.3
Date: Mon, 10 Dec 2018 11:37:31 +0000
Message-ID: <49400.c445786135@nixpkgs.nixlore.dev>
In-Reply-To: <49400@nixpkgs.nixlore.dev>
References: <49400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49400#issuecomment-445786135
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the behavior observed with the above patch applied
```
➜ nix-shell -I nixpkgs=. -p python3Packages.pyqt5 python3

[nix-shell:~/nixpkgs]$ echo $PYTHONPATH
/nix/store/93bfhjg1cr2650in7wzqv309kdyl7i8b-python3.7-sip-4.19.13/lib/python3.7/site-packages:/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/site-packages:/nix/store/q4bf5k1j6xgs621jp3mxmydxjxgfbalj-python3.7-setuptools-40.6.2/lib/python3.7/site-packages:/nix/store/pgpkq47dbakpcpmkf7gsw8d9kd4pv14f-python3.7-PyQt-5.11.3/lib/python3.7/site-packages:/nix/store/93bfhjg1cr2650in7wzqv309kdyl7i8b-python3.7-sip-4.19.13/lib/python3.7/site-packages:/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/site-packages:/nix/store/q4bf5k1j6xgs621jp3mxmydxjxgfbalj-python3.7-setuptools-40.6.2/lib/python3.7/site-packages:/nix/store/pgpkq47dbakpcpmkf7gsw8d9kd4pv14f-python3.7-PyQt-5.11.3/lib/python3.7/site-packages

[nix-shell:~/nixpkgs]$ python
Python 3.7.1 (default, Oct 20 2018, 06:25:16)
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import PyQt5.sip
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'PyQt5.sip'
>>>

[nix-shell:~/nixpkgs]$ exit

➜ nix-shell -I nixpkgs=. -p python3Packages.sip python3

[nix-shell:~/nixpkgs]$ echo $PYTHONPATH
/nix/store/93bfhjg1cr2650in7wzqv309kdyl7i8b-python3.7-sip-4.19.13/lib/python3.7/site-packages:/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/site-packages:/nix/store/q4bf5k1j6xgs621jp3mxmydxjxgfbalj-python3.7-setuptools-40.6.2/lib/python3.7/site-packages:/nix/store/93bfhjg1cr2650in7wzqv309kdyl7i8b-python3.7-sip-4.19.13/lib/python3.7/site-packages:/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/site-packages:/nix/store/q4bf5k1j6xgs621jp3mxmydxjxgfbalj-python3.7-setuptools-40.6.2/lib/python3.7/site-packages

[nix-shell:~/nixpkgs]$ python
Python 3.7.1 (default, Oct 20 2018, 06:25:16)
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import PyQt5.sip
>>>

[nix-shell:~/nixpkgs]$ exit
```
I don't know why it fails in the first case because the sip module is in the PYTHONPATH and the only thing added is `python3.7-PyQt`
