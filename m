From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BCC Python 3 Support
Date: Sat, 25 Aug 2018 10:55:54 +0000
Message-ID: <45619.c415961078@nixpkgs.nixlore.dev>
In-Reply-To: <45619@nixpkgs.nixlore.dev>
References: <45619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45619#issuecomment-415961078
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it seems like this should be moved to `python-packages.nix` because it is also used as `import bcc`.
You can move the expression to `pkgs/development/python-modules/bcc`, modify it appropriately and call it from `python-packages.nix`.
Then, you should be able to add it to `linuxPackages` like so:
```
bcc = with python3.pkgs; toPythonApplication (bcc.override {
  inherit kernel;
});
```
However, in order to use `pythonPackages.bcc` you'd then probably have to override the kernel to the correct version as well because `pythonPackages` does obviously not differentiate between kernel versions.
