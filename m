From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adding python package in overlay via callPackage
Date: Tue, 10 Oct 2017 08:07:22 +0000
Message-ID: <30267.c335394464@nixpkgs.nixlore.dev>
In-Reply-To: <30267@nixpkgs.nixlore.dev>
References: <30267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30267#issuecomment-335394464
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had seen the doc but had missed the  `pythonPackages = python.pkgs;`
This works
```
  python = super.python.override {
     # Careful, we're using a different self and super here!
    packageOverrides = self: super: {
      # if (super.pkgs ? pygccxml) then null else
        pygccxml =  super.callPackage ../pygccxml.nix {
        # pkgs = super.pkgs;
        # pythonPackages = self.pkgs.python3Packages;
      };
    };
  };

  pythonPackages = python.pkgs;

```
