From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: init at 0.9.14
Date: Sat, 02 Dec 2017 15:57:48 +0000
Message-ID: <32092.c348701060@nixpkgs.nixlore.dev>
In-Reply-To: <32092@nixpkgs.nixlore.dev>
References: <32092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32092#issuecomment-348701060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a library still missing:
```console
$ eolie
Traceback (most recent call last):
  File "/nix/store/knlpysaddcr8xhrhncif1ssmk2czyinx-eolie-0.9.14/bin/.eolie-wrapped", line 24, in <module>
    from eolie.application import Application
  File "/nix/store/knlpysaddcr8xhrhncif1ssmk2czyinx-eolie-0.9.14/lib/python3.6/site-packages/eolie/application.py", line 17, in <module>
    gi.require_version('Secret', '1')
  File "/nix/store/59dbjmwa3asrhmwv3nbw7qpr2ssmlykm-python3.6-pygobject-3.24.1/lib/python3.6/site-packages/gi/__init__.py", line 118, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Secret not available
```
