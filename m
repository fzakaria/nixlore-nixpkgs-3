From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flexget 3.1.11 causing crash
Date: Sat, 25 Jan 2020 09:28:49 +0000
Message-ID: <78459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78459
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I just tried to update my system today. It updated Flexget from 3.0.31 to 3.1.11. Installation went smooth but flexget ultimatively crashes when running.

**To Reproduce**
Steps to reproduce the behavior:

1. Install flexget
2. Configure it
3. Run it

**Expected behavior**
No crash

**Actual behavior**
```
TypeError: opt() got an unexpected keyword argument 'colors'
Traceback (most recent call last):
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/task.py", line 521, in __run_plugin
    result = method(*args, **kwargs)
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/event.py", line 20, in __call__
    return self.func(*args, **kwargs)
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/plugins/filter/quality.py", line 34, in on_task_filter
    entry.reject('%s does not match quality requirement %s' % (entry['quality'], reqs))
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/entry.py", line 174, in reject
    self.run_hooks('reject', reason=reason, **kwargs)
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/entry.py", line 102, in run_hooks
    func(self, **kwargs)
  File "/nix/store/srkk4yrh8qmgbma8pghxbnbds7di854f-FlexGet-3.1.11/lib/python3.7/site-packages/flexget/plugins/operate/verbose.py", line 32, in verbose_details
    task_logger.opt(colors=True).verbose(f"{act.log_markup}: {{}}", msg)
TypeError: opt() got an unexpected keyword argument 'colors'
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 20.03.git.88de34b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(hyper): `""`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78459
