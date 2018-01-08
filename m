From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedometer: init at 2.8
Date: Mon, 08 Jan 2018 20:02:43 +0000
Message-ID: <33627.c356079653@nixpkgs.nixlore.dev>
In-Reply-To: <33627@nixpkgs.nixlore.dev>
References: <33627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33627#issuecomment-356079653
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something's up with how the 'speedometer' program is made (the one without the .py extension):
```
$ ./result/bin/speedometer
Traceback (most recent call last):
  File "/nix/store/rya13rvcr49p2hsnv099143dh7rwam6m-speedometer-2.8/bin/.speedometer-wrapped", line 8, in <module>
    from speedometer import console
  File "/nix/store/rya13rvcr49p2hsnv099143dh7rwam6m-speedometer-2.8/bin/speedometer.py", line 2
    export PATH='/nix/store/6yb5rvr6rvgvx8ylpchwz808djfw07rb-python-2.7.14/bin:/nix/store/rya13rvcr49p2hsnv099143dh7rwam6m-speedometer-2.8/bin:/nix/store/i5ig950zqwln4qi8wfaivgp3bjzzl3jz-python2.7-setuptools-38.2.5/bin'${PATH:+':'}$PATH
              ^
SyntaxError: invalid syntax
```
