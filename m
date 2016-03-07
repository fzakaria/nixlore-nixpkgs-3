From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add django-hijack and dependencies
Date: Mon, 07 Mar 2016 15:59:23 +0000
Message-ID: <12820.c193314711@nixpkgs.nixlore.dev>
In-Reply-To: <12820@nixpkgs.nixlore.dev>
References: <12820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12820#issuecomment-193314711
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I knew it had to work, but it took me some time before I figured out what was going wrong.

See my example, `blaze` depends on `pandas` which depends on `scipy`.
What you're missing is `rec`, you want `python27Packages.override { self = ...` to use the `python27Packages` you are defining right there.
```
with import <nixpkgs> {};

(let

newpkgs = pkgs.overridePackages(self: super: rec {
  python35Packages = super.python35Packages.override {
    self = python35Packages // { scipy = python35Packages.scipy_0_16;};
  };
});
in pkgs.python35.buildEnv.override{
  extraLibs = [newpkgs.python35Packages.blaze ];
}).env
```
I will add this example to the docs in #13700
