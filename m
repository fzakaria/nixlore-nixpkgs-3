From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Fri, 29 Mar 2019 23:39:21 +0000
Message-ID: <44505.c478180624@nixpkgs.nixlore.dev>
In-Reply-To: <44505@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#issuecomment-478180624
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails to run for me:
```
Traceback (most recent call last):
  File "/nix/store/92wzfvip0pvkhzi44029hybm7vjmwxdh-gscrabble-unstable-2019-03-11/bin/..gscrabble-wrapped-wrapped", line 15, in <module>
    import gscrabble
  File "/nix/store/92wzfvip0pvkhzi44029hybm7vjmwxdh-gscrabble-unstable-2019-03-11/share/GScrabble/modules/gscrabble.py", line 11, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/bncy9d114kp08ln751f89qvgb674j6qf-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
It seems the GI overrides from `${python3.pkgs.gst-python}/lib/python3.7/site-packages/gi/overrides` are not being picked up.

I however don't know how the gio override magic works :-)
