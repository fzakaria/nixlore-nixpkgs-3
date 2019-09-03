From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h11: add pytest5 compatability
Date: Tue, 03 Sep 2019 18:59:16 +0000
Message-ID: <67896.c527593215@nixpkgs.nixlore.dev>
In-Reply-To: <67896@nixpkgs.nixlore.dev>
References: <67896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67896#issuecomment-527593215
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-review doesn't build for me, it just hangs with the message below.

h11 is a uvicorn dependency, but I'm not sure what's going on here.

```
$ nix-review pr 67896
remote: Enumerating objects: 323, done.
remote: Counting objects: 100% (323/323), done.
...
builder for '/nix/store/8z9b1665n08hx9ha7fdswl8z02qasq3f-python3.7-uvicorn-0.8.4.drv' failed with exit code 1; last 10 log lines:
  adding 'uvicorn-0.8.4.dist-info/top_level.txt'
  adding 'uvicorn-0.8.4.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  installing
  /build/uvicorn-0.8.4/dist /build/uvicorn-0.8.4
  Processing ./uvicorn-0.8.4-py3-none-any.whl
  Requirement already satisfied: httptools==0.0.13; sys_platform != "win32" and sys_platform != "cygwin" and platform_python_implementation != "pypy" in /nix/store/pdizzgdn34frmiwh8kxzxxyih9kmxqjb-python3.7-httptools-0.0.13/lib/python3.7/site-packages (from uvicorn==0.8.4) (0.0.13)
  Collecting uvloop==0.12.*; sys_platform != "win32" and sys_platform != "cygwin" and platform_python_implementation != "pypy" (from uvicorn==0.8.4)
  ERROR: Could not find a version that satisfies the requirement uvloop==0.12.*; sys_platform != "win32" and sys_platform != "cygwin" and platform_python_implementation != "pypy" (from uvicorn==0.8.4) (from versions: none)
ERROR: No matching distribution found for uvloop==0.12.*; sys_platform != "win32" and sys_platform != "cygwin" and platform_python_implementation != "pypy" (from uvicorn==0.8.4)
cannot build derivation '/nix/store/spic0gp923dh0xkrn5p12zgn4yycz73q-python3.7-starlette-0.12.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cnjixkvlqgvf563qlf4k1aw6v6dgwclf-python3.7-fastapi-0.33.0.drv': 2 dependencies couldn't be built
[1/0/2 built (1 failed), 0.0 MiB DL] building python3.7-mitmproxy-4.0.4 (installCheckPhase): test/mitmproxy/net/websockets/t[0 built (1 failed), 0.0 MiB DL]
```
