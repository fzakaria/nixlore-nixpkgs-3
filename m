From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `No module named pkg_resources` in develop mode
Date: Wed, 18 Jul 2018 15:15:09 +0000
Message-ID: <40971.c405967620@nixpkgs.nixlore.dev>
In-Reply-To: <40971@nixpkgs.nixlore.dev>
References: <40971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40971#issuecomment-405967620
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same issue when inside a nix-shell and execute tool i installed using pip.
```
nix run '((import <nixpkgs> {}).python35.withPackages (ps: with ps; [pip bcrypt cryptography lxml pynacl]))'
pip install --user https://github.com/greenbone/gvm-tools/archive/1.3.1.tar.gz
[davidak@nixos:~/code/gsm-performance-check]$ gvm-cli socket --xml "<get_version/>"
Traceback (most recent call last):
  File "/home/davidak/.local/bin/gvm-cli", line 6, in <module>
    from pkg_resources import load_entry_point
ImportError: No module named 'pkg_resources'
```
