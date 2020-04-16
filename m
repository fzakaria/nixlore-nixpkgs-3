From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: 1.1.24 -> 1.2.1
Date: Thu, 16 Apr 2020 21:39:42 +0000
Message-ID: <85195.r395018818@nixpkgs.nixlore.dev>
In-Reply-To: <85195@nixpkgs.nixlore.dev>
References: <85195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85195#pullrequestreview-395018818
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note sure if a regression, but:
```
$ ./result/bin/backintime
Traceback (most recent call last):
  File "/nix/store/1f1f74j29i02v211pq9zm22pcfmkwi9a-backintime-common-1.2.1/share/backintime/common/backintime.py", line 27, in <module>
    import config
  File "/nix/store/1f1f74j29i02v211pq9zm22pcfmkwi9a-backintime-common-1.2.1/share/backintime/common/config.py", line 32, in <module>
    import tools
  File "/nix/store/1f1f74j29i02v211pq9zm22pcfmkwi9a-backintime-common-1.2.1/share/backintime/common/tools.py", line 51, in <module>
    import dbus
ModuleNotFoundError: No module named 'dbus'
```
