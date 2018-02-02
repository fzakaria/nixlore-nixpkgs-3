From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Fri, 02 Feb 2018 04:48:53 +0000
Message-ID: <31168.c362485630@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362485630
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is worse, this behaviour is expected, according to How programs get run:

If you look at python scripts; they are wrapped and have a line like the following added at the top:

```
import sys;import site;import functools;sys.argv[0] = '/nix/store/61g260ahw9lv14wxb9nqs3an9369nyjr-python3.6-Flask-0.12.2/bin/flask';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/61g260ahw9lv14wxb9nqs3an9369nyjr-python3.6-Flask-0.12.2/lib/python3.6/site-packages','/nix/store/ym1q0yx04j2bflkdxzzx9c5ylqq7pq3g-python3.6-itsdangerous-0.24/lib/python3.6/site-packages','/nix/store/dpndrxnzihplj5wvyvr655f2jf0zi2gf-python3.6-setuptools-36.4.0/lib/python3.6/site-packages','/nix/store/v16kbay8iam1nvh95lahy0607214ygj7-python3.6-click-6.7/lib/python3.6/site-packages','/nix/store/2427r8r1nm9bjvxlfrvpz4pxkpq32d8g-python3.6-Werkzeug-0.12.2/lib/python3.6/site-packages','/nix/store/fgxbxaphcns2i488jr446vva17a9f4my-python3.6-Jinja2-2.9.6/lib/python3.6/site-packages','/nix/store/zdzj3ygv5frl31mmlmxc7siizjw5g4pf-python3.6-markupsafe-1.0/lib/python3.6/site-packages'], site._init_pathinfo());
```

So you can that they have to change `sys.argv[0]`; just like we could patch gjs to do.


> We should probably take a look at Polari where it somehow works. Maybe, using hardcoded program name for loading the gresource file?

For me, Polari exhibits the same bug.  Is that what you are referring to?
