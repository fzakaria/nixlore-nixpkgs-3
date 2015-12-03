From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-mopify: ImportError: No module named configobj
Date: Thu, 03 Dec 2015 12:05:26 +0000
Message-ID: <11426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11426
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mopidy standalone works, but with `extensionPackages = [ pkgs.mopidy-mopify ];` I get:
```
# systemctl status mopidy -l
● mopidy.service - mopidy music player daemon
   Loaded: loaded (/nix/store/i0v5335w4ch160424ac70qxdd886iggr-unit-mopidy.service/mopidy.service)
   Active: failed (Result: exit-code) since Thu 2015-12-03 12:59:07 CET; 30s ago
  Process: 13544 ExecStart=/nix/store/zjfg6ydj78gzyc3s8f0g5ysbxzrdq2gl-mopidy-launcher/bin/mopidy --config /nix/store/cdzxssfdfg1hc24yq63hm16rycf0fwx2-mopidy.conf (code=exited, status=1/FAILURE)
  Process: 13540 ExecStartPre=/nix/store/y967p3lh2nracsy73pkjfjan38vih10k-unit-script/bin/mopidy-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 13544 (code=exited, status=1/FAILURE)

Dec 03 12:59:07 thinkpad mopidy[13544]: File "/nix/store/v930s7l861my7haprl8r2w0d9aar29cs-python2.7-setuptools-18.2/lib/python2.7/site-packages/setuptools-18.2-py2.7.egg/pkg_resources/__init__.py", line 2361, in resolve
Dec 03 12:59:07 thinkpad mopidy[13544]: module = __import__(self.module_name, fromlist=['__name__'], level=0)
Dec 03 12:59:07 thinkpad mopidy[13544]: File "/nix/store/ki10hvxwym2af647inc0sad6na7i3kjb-python2.7-mopidy-mopify-1.5.1/lib/python2.7/site-packages/mopidy_mopify/__init__.py", line 6, in <module>
Dec 03 12:59:07 thinkpad mopidy[13544]: import sync
Dec 03 12:59:07 thinkpad mopidy[13544]: File "/nix/store/ki10hvxwym2af647inc0sad6na7i3kjb-python2.7-mopidy-mopify-1.5.1/lib/python2.7/site-packages/mopidy_mopify/sync.py", line 7, in <module>
Dec 03 12:59:07 thinkpad mopidy[13544]: from configobj import ConfigObj, ConfigObjError
Dec 03 12:59:07 thinkpad mopidy[13544]: ImportError: No module named configobj
Dec 03 12:59:07 thinkpad systemd[1]: mopidy.service: main process exited, code=exited, status=1/FAILURE
Dec 03 12:59:07 thinkpad systemd[1]: Unit mopidy.service entered failed state.
Dec 03 12:59:07 thinkpad systemd[1]: mopidy.service failed.
```
Sounds like a missing dependency? @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11426
