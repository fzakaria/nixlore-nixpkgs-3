From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywbem: 0.10.0 -> 0.12.6
Date: Mon, 03 Dec 2018 15:19:23 +0000
Message-ID: <51253.c443746655@nixpkgs.nixlore.dev>
In-Reply-To: <51253@nixpkgs.nixlore.dev>
References: <51253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51253#issuecomment-443746655
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe using installCheckPhase helps. Also I am not 100% sure, this will add wbemcli to PATH. However PATH=$PATH:$out/bin should work then.

Weird, I looked again and noticed that just adding `PATH=$PATH:$out/bin` to checkPhase (what I did initially) results in:
```
E           AssertionError: Test test_timeout: Unexpected exit code (expected 0, got 1) from command:
E           wbemcli http://blah -t 10 -s /build/pywbem-0.12.6/testsuite/wbemcli_quit_script.py
E           stderr:
E           Traceback (most recent call last):
E             File "/nix/store/1xc57f88y5v12awzpw9cywvrrbr072b0-python2.7-pywbem-0.12.6/bin/.wbemcli-wrapped", line 5, in <module>
E               import wbemcli
E             File "/nix/store/1xc57f88y5v12awzpw9cywvrrbr072b0-python2.7-pywbem-0.12.6/bin/wbemcli.py", line 2
E               export PATH='/nix/store/xdrv82i6qxf2llvk6iiwzrcsjrcbwdkx-python-2.7.15/bin:/nix/store/1xc57f88y5v12awzpw9cywvrrbr072b0-python2.7-pywbem-0.12.6/bin:/nix/store/7nacw0g7k4x6h7hs3flwaq7h80gblg6z-python2.7-setuptools-40.4.3/bin:/nix/store/zfnygr1s20p0472wrdrs3qv9xjjbiqyz-python2.7-pbr-4.2.0/bin'${PATH:+':'}$PATH
E                         ^
E           SyntaxError: invalid syntax
```
