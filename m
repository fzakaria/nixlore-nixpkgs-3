From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Mon, 10 Apr 2017 20:52:27 +0000
Message-ID: <24772.c293075340@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-293075340
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of renaming and removed the uses of the module param.  I left the old names deprecated for the module param and stuff in all-packages, but the changes to the package params named `pkgs_i686` would be breaking for overrides.

I went with lisp-case names since that seems to be the general trend.

```
  pkgs-i686 =
    if system == "x86_64-linux" then
      forceSystem "i686-linux" "i386"
    else
      self;
```
I based this on stdenv_32bit, but it seems a bit dirty.  Maybe it should have a case for i686-linux -> self, and error otherwise?  Is `self` even correct here?
