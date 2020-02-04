From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.mailman has unresolved dependency on urllib3
Date: Tue, 04 Feb 2020 13:03:31 +0000
Message-ID: <79222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79222
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs.mailman` binary fails because of missing dependencies:

~~~
$ nix-shell --run "mailman --help" --packages mailman
Traceback (most recent call last):
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/xmlconfig.py", line 391, in endElementNS
    self.context.end()
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/config.py", line 703, in end
    self.stack.pop().finish()
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/config.py", line 867, in finish
    args = toargs(context, *self.argdata)
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/config.py", line 1686, in toargs
    args[str(name)] = field.fromUnicode(s)
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/fields.py", line 268, in fromUnicode
    v = vt.fromUnicode(s)
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/fields.py", line 171, in fromUnicode
    value = self.context.resolve(name)
  File "/nix/store/bp3s0p4as6cp8nlq1q54v1a9rpfl4s44-python3.7-zope.configuration-4.3.1/lib/python3.7/site-packages/zope/configuration/config.py", line 225, in resolve
    __import__(mname)
  File "/nix/store/inbicm302jijynnf5lsqwz1f1hhkwrk1-python3.7-mailman-3.3.0/lib/python3.7/site-packages/mailman/model/autorespond.py", line 25, in <module>
    from mailman.utilities.datetime import today
  File "/nix/store/inbicm302jijynnf5lsqwz1f1hhkwrk1-python3.7-mailman-3.3.0/lib/python3.7/site-packages/mailman/utilities/datetime.py", line 27, in <module>
    from mailman.testing import layers
  File "/nix/store/inbicm302jijynnf5lsqwz1f1hhkwrk1-python3.7-mailman-3.3.0/lib/python3.7/site-packages/mailman/testing/layers.py", line 43, in <module>
    from mailman.testing.helpers import (
  File "/nix/store/inbicm302jijynnf5lsqwz1f1hhkwrk1-python3.7-mailman-3.3.0/lib/python3.7/site-packages/mailman/testing/helpers.py", line 46, in <module>
    from requests import request
  File "/nix/store/hda8sq9vmyz2p5z1zv08vw8k6wiwpjsx-python3.7-requests-2.22.0/lib/python3.7/site-packages/requests/__init__.py", line 43, in <module>
    import urllib3
ModuleNotFoundError: No module named 'urllib3'
~~~

ping @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79222
