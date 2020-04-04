From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qweechat: depends on python27Packages.setuptools to run
Date: Sat, 04 Apr 2020 13:13:33 +0000
Message-ID: <84253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84253
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:
```bash
$ nix-shell -p qweechat --run qweechat --pure
Traceback (most recent call last):
  File "/nix/store/jvqd77r7ppl1dw5kn29hfp3wzl2y95l7-qweechat-unstable-2016-07-29/bin/.qweechat-wrapped", line 6, in <module>
    from qweechat.qweechat import main
  File "/nix/store/jvqd77r7ppl1dw5kn29hfp3wzl2y95l7-qweechat-unstable-2016-07-29/lib/python2.7/site-packages/qweechat/qweechat.py", line 38, in <module>
    from pkg_resources import resource_filename
ImportError: No module named pkg_resources
```
Workaround:
`nix-shell -p python27Packages.setuptools qweechat --run qweechat --pure`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84253
