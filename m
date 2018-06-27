From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flask-restful tests fail broken with aniso8601 >3.0
Date: Wed, 27 Jun 2018 08:37:06 +0000
Message-ID: <42641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42641
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Commit https://github.com/NixOS/nixpkgs/commit/142db78f08161a0f383d91b54c657f00ec16fe50 updated aniso from 3.0.0 to 3.0.2. 
flask-restful 0.3.6 has a broken test when using [aniso > 3.0.0](https://github.com/flask-restful/flask-restful/commit/54979f0a49b2217babc53c5b65b5df10b6de8e05).


### Steps to reproduce
Build flask-restful after commit https://github.com/NixOS/nixpkgs/commit/142db78f08161a0f383d91b54c657f00ec16fe50.
test ```tests.test_inputs.test_bad_isointervals``` fails.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gsqxmqmpbq40d62z0fnbyih00lgzx0ac-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42641
