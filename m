From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] khal: 0.9.10 -> 0.10.0
Date: Thu, 28 Mar 2019 11:57:14 +0000
Message-ID: <58324.c477564914@nixpkgs.nixlore.dev>
In-Reply-To: <58324@nixpkgs.nixlore.dev>
References: <58324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58324#issuecomment-477564914
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into a weird bug:
```
./result/bin/khal calendar                               Thu 28 Mar 2019 12:56:41 PM CET
Traceback (most recent call last):
  File "/nix/store/9a275n04cphzvs2fsiv32nyyi54y1qzm-khal-0.10.0/bin/.khal-wrapped", line 11, in <module>
    sys.exit(main_khal())
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/core.py", line 764, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/core.py", line 717, in main
    rv = self.invoke(ctx)
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/core.py", line 1137, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/core.py", line 956, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/core.py", line 555, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages/click/decorators.py", line 17, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/9a275n04cphzvs2fsiv32nyyi54y1qzm-khal-0.10.0/lib/python3.7/site-packages/khal/cli.py", line 266, in calendar
    multi_calendar_select(ctx, include_calendar, exclude_calendar)
  File "/nix/store/9a275n04cphzvs2fsiv32nyyi54y1qzm-khal-0.10.0/lib/python3.7/site-packages/khal/cli.py", line 165, in build_collection
    'priority': cal['priority'],
  File "/nix/store/0w0py9sa3912782fnir4qi3hwlbnaf0j-python3.7-configobj-5.0.6/lib/python3.7/site-packages/configobj.py", line 554, in __getitem__
    val = dict.__getitem__(self, key)
KeyError: 'priority'
```
