From: "parthshah1509" <parthshah1509@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Tue, 02 Oct 2018 05:20:19 +0000
Message-ID: <21671.c426152238@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-426152238
X-GitHub-Login: parthshah1509
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, after digging a bit on what exactly went wrong, it seems that `pycrptodome` is **not** suitable as a drop-in replacement and it has a lot of backwards-incompatible changes, see for example https://github.com/Legrandin/pycryptodome/blob/57548f05eec372932f54b552fecf0f0f1d54d941/Changelog.rst#breaks-in-compatibility.
> 
> For example this is the exception that's now thrown with the gotr plugin:
> 
> ```python
> Traceback (most recent call last):
>   File "/nix/store/i64sgga5635s5y9jmrwdbgybsvh182l0-gajim-0.16.6/share/gajim/src/common/ged.py", line 93, in raise_event
>     if handler(*args, **kwargs):
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/otrmodule.py", line 562, in handle_incoming_msg
>     appdata={'thread':event.session.thread_id if event.session else None})
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/context.py", line 196, in receiveMessage
>     self.handleQuery(message, appdata=appdata)
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/context.py", line 390, in handleQuery
>     self.authStartV2(appdata=appdata)
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/context.py", line 398, in authStartV2
>     self.crypto.startAKE(appdata=appdata)
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/crypt.py", line 259, in startAKE
>     outMsg = self.ake.startAKE()
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/crypt.py", line 352, in startAKE
>     self.encgx = AESCTR(self.r).encrypt(gxmpi)
>   File "/home/aszlig/.local/share/gajim/plugins/gotr/potr/compatcrypto/pycrypto.py", line 52, in AESCTR
>     return Cipher.AES.new(key, Cipher.AES.MODE_CTR, counter=counter)
>   File "/nix/store/8lcqn954v2vm86rv7d4wpn2yr95gwvfb-pycryptodome-3.4.3/lib/python2.7/site-packages/Crypto/Cipher/AES.py", line 260, in new
>     return _create_cipher(sys.modules[__name__], key, mode, *args, **kwargs)
>   File "/nix/store/8lcqn954v2vm86rv7d4wpn2yr95gwvfb-pycryptodome-3.4.3/lib/python2.7/site-packages/Crypto/Cipher/__init__.py", line 130, in _create_cipher
>     return modes[mode](factory, **kwargs)
>   File "/nix/store/8lcqn954v2vm86rv7d4wpn2yr95gwvfb-pycryptodome-3.4.3/lib/python2.7/site-packages/Crypto/Cipher/_mode_ctr.py", line 319, in _create_ctr_cipher
>     _counter = dict(counter)
> TypeError: 'Counter' object is not iterable
> ```

Hey,
How do I work around with this?
I am kinda new to this.
