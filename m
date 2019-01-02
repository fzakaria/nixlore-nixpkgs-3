From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytest: introduce runTests function
Date: Wed, 02 Jan 2019 12:08:46 +0000
Message-ID: <53142.c450848402@nixpkgs.nixlore.dev>
In-Reply-To: <53142@nixpkgs.nixlore.dev>
References: <53142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53142#issuecomment-450848402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`runTests` returns a string, and can therefore unfortunately not be overridden. If, instead, `buildPython*` would accept a parameter, say, `checkConfig`, whose value corresponds to an attribute set, then it would be possible to write:
```
buildPythonPackage {
  ...

  checkConfig = {
    runner = pytest;
    variables.FOO = "bar";
    disabledTests = [
      "test_this"
    ];
  };
}
```
where the runner gets to decide how to invoke the test.
I don't want to over-engineer it (mainly just have a solution for `disabledTests`), but considering we have different test runners it may be convenient. At the same time, `nose` is being used fewer and fewer.
