From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Mon, 24 Apr 2017 23:40:24 +0000
Message-ID: <24986.c296851251@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-296851251
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the [onboard guys](https://answers.launchpad.net/onboard/+question/625302) gave me some input and I was able to get onboard building, I'm getting some  errors though when run. I'm not sure if it's a Nix thing or an onboard thing.

I also changed things to use the Nix specific functions.

I'm now getting the following error when onboard is run:
```
Traceback (most recent call last):
  File "/nix/store/ar8sjdlrwvaq30gp4mgc3y4xz8nwsy7x-onboard-1.4.1/bin/..onboard-wrapped-wrapped", line 36, in <module>
    from Onboard.OnboardGtk import OnboardGtk as Onboard
  File "/nix/store/ar8sjdlrwvaq30gp4mgc3y4xz8nwsy7x-onboard-1.4.1/lib/python3.5/site-packages/Onboard/OnboardGtk.py", line 35, in <module>
    require_gi_versions()
  File "/nix/store/ar8sjdlrwvaq30gp4mgc3y4xz8nwsy7x-onboard-1.4.1/lib/python3.5/site-packages/Onboard/Version.py", line 24, in require_gi_versions
    gi.require_version('Gtk', '3.0')
  File "/nix/store/sgqhypg37ad4gvgsj5r9gvz1a680xzh3-python3.5-pygobject-3.22.0/lib/python3.5/site-packages/gi/__init__.py", line 118, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available 

```
