From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Credstash not runnable as an application
Date: Fri, 05 Oct 2018 12:30:28 +0000
Message-ID: <47751.c427348996@nixpkgs.nixlore.dev>
In-Reply-To: <47751@nixpkgs.nixlore.dev>
References: <47751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47751#issuecomment-427348996
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg It looks like setting `dontWrapPythonPrograms = true;` breaks dependency lookups. I set up an overlay to try it:
```nix
self: super: {
  pythonX = self.python.override {
    packageOverrides = self': super': {
      credstash = super'.credstash.overridePythonAttrs(old: rec {
        dontWrapPythonPrograms = true;
      });
    };
  };
}
```
and installed:
```
$ nix-env --install --attr nixos.pythonX.pkgs.credstash
```
But now I get:
```
$ credstash setup
Traceback (most recent call last):
  File "/home/ivan/.nix-profile/bin/credstash", line 7, in <module>
    from credstash import main
  File "/nix/store/r4xwdkm0077c52dvqkrsrvshjl0kxq9g-python2.7-credstash-1.14.0/bin/credstash.py", line 26, in <module>
    import boto3
ImportError: No module named boto3
```
