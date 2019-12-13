From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 13:09:38 +0000
Message-ID: <75054.c565435581@nixpkgs.nixlore.dev>
In-Reply-To: <75054@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#issuecomment-565435581
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I have some problems after trying to make things like in your review.

I get error:
```
✦ ➜ /nix/store/5l9ckal7javjd04qa4n2afsmlal9naj5-dupeguru-4.0.4/bin/dupeguru
Traceback (most recent call last):
  File "/nix/store/5l9ckal7javjd04qa4n2afsmlal9naj5-dupeguru-4.0.4/bin/dupeguru", line 12, in <module>
    from PyQt5.QtCore import QCoreApplication, QSettings
ModuleNotFoundError: No module named 'PyQt5'
```
It looks like required packages are not in the python interpreter what wraps `out/bin/dupguru` . I had the same error on start but here I don't know what to do or how to analyze the problem. Can you give any advice about figuring out why it fails?

But as I know I made default.nix correct, all by instructions. Can you please review changes, maybe I am mistaken somewhere? The problem can be in dupguru itself its Makefile is a little "broken" .
(the pr files are updated somehow it is not displaying in the tread)
