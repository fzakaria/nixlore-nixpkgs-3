From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: jailbreak Python packages by default, when doCheck = true;
Date: Tue, 18 Feb 2020 08:45:13 +0000
Message-ID: <80416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80416
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by patch list for https://github.com/nixos/nixpkgs/blob/master/pkgs/development/python-modules/apache-airflow/default.nix#L138-L164

Introduce `doJailbreak :: Boolean` for python derivation. When it is true (default when `doCheck = true`), jailbreak all deps by using `sed` on known locations. When false, jails can be specified imperatively with `pythonJailbreak` command:
```
jailbreaks = [ "flask-caching" "jinja2" "pandas" ];
postPatch = ''
  pythonJailbreak --jailbreaks "$jailbreaks" setup.py
  pythonJailbreak --jailbreaks "$jailbreaks" requirements.txt
''
```
Not sure if it's worth making `doJailbreak` a function like haskell infra has. IMO jailbreak list (and jailbreak status) should live as close to `src` as possible.

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80416
