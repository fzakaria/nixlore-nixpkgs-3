From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: restart doesn't work
Date: Mon, 15 Oct 2018 12:15:49 +0000
Message-ID: <25832.c429829546@nixpkgs.nixlore.dev>
In-Reply-To: <25832@nixpkgs.nixlore.dev>
References: <25832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25832#issuecomment-429829546
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder I've got the same error on current master when type `:restart`:
```
Traceback (most recent call last):
  File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/runpy.py", line 193, in _run_module_as_main
    "__main__", mod_spec)
  File "/nix/store/nrl0l79a48924xb0897ap572xf29ciir-python3-3.6.6/lib/python3.6/runpy.py", line 85, in _run_code
    exec(code, run_globals)
  File "/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/lib/python3.6/site-packages/qutebrowser/__main__.py", line 25, in <module>
    import qutebrowser.qutebrowser
  File "/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/lib/python3.6/site-packages/qutebrowser/qutebrowser.py", line 54, in <module>
    from qutebrowser.utils import log
  File "/nix/store/icqx7sw9w9azwj3h5cfwz1iak8gk2h28-qutebrowser-1.5.1/lib/python3.6/site-packages/qutebrowser/utils/log.py", line 35, in <module>
    from PyQt5 import QtCore
ModuleNotFoundError: No module named 'PyQt5'
```
Tested on:
* `19.03.git.fe91334 (Koi)`
* `qutebrowser v1.5.1`
