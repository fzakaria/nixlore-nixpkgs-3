From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup fails to start
Date: Tue, 11 Aug 2020 18:26:34 +0000
Message-ID: <85515.c672166526@nixpkgs.nixlore.dev>
In-Reply-To: <85515@nixpkgs.nixlore.dev>
References: <85515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85515#issuecomment-672166526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on release-20.03 and got
```
nix shell nixpkgs/release-20.03#ibus 

ibus-setup                                                                                                                                      
Traceback (most recent call last):
  File "/nix/store/01djnnw9gh2cazjr1nqakazdsag8xsc0-ibus-1.5.21/share/ibus/setup/main.py", line 38, in <module>
    gi_require_version('IBus', '1.0')
  File "/nix/store/hz347980f49wjxcgn6whmyyvfa3xavpg-python3-3.7.6-env/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace IBus not available
```
but it is fixed on master. I'll backport this to 20.03.
