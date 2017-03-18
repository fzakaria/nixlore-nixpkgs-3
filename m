From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-shell -p pythonPackages.setuptools" not working
Date: Sat, 18 Mar 2017 16:11:57 +0000
Message-ID: <24011.c287556060@nixpkgs.nixlore.dev>
In-Reply-To: <24011@nixpkgs.nixlore.dev>
References: <24011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24011#issuecomment-287556060
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: You're absolutely right.

Adding --pure:

```
NIX_PATH=nixpkgs=$PWD nix-shell --pure -p pythonPackages.setuptools --run "python -c 'import setuptools'"
/run/user/1000/nix-shell.HQesmE/rc: line 1: python: command not found
```

Adding python:

```
NIX_PATH=nixpkgs=$PWD nix-shell --pure -p pythonPackages.setuptools -p python --run "python -c 'import setuptools'"
(no error)
```

Thank you!

I find it weird that it worked with 'mechanize' (arbitrary package) but not 'setuptools' though...
