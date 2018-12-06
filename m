From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gateone: needs tornado_4
Date: Thu, 06 Dec 2018 04:50:28 +0000
Message-ID: <51435.c444747549@nixpkgs.nixlore.dev>
In-Reply-To: <51435@nixpkgs.nixlore.dev>
References: <51435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51435#issuecomment-444747549
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace : Non-NixOS worked fine when just running the package. Ran into issues with the service on NixOS:

1) The pidDir is not created.
2) After that was resolved, the service error-ed with the following:
```
systemd[1]: Starting GateOne web-based terminal...
systemd[1]: Started GateOne web-based terminal.
gateone[15438]: Traceback (most recent call last):
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/bin/.gateone-wrapped", line 8, in <module>
gateone[15438]:     from gateone.core.server import main
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/core/server.py", line 402, in <module>
gateone[15438]:     from gateone.auth.authorization import require, authenticated, policies
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/auth/authorization.py", line 38, in <module>
gateone[15438]:     @memoize
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/core/utils.py", line 290, in __init__
gateone[15438]:     MEMO = AutoExpireDict(timeout=timeout, interval="30s")
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/core/utils.py", line 161, in __init__
gateone[15438]:     self.interval = kwargs.pop('interval')
gateone[15438]:   File "/nix/store/mi80nhj95lpxzh92wr7imzvwwfkcch5q-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/core/utils.py", line 211, in interval
gateone[15438]:     self._timeout_checker, value, io_loop=self.io_loop)
gateone[15438]: TypeError: __init__() got an unexpected keyword argument 'io_loop'
gateone[15438]: Exception AttributeError: "'AutoExpireDict' object has no attribute '_key_watcher'" in <bound method AutoExpireDict.__del__ of {}> ignored
systemd[1]: gateone.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: gateone.service: Failed with result 'exit-code'.
```
