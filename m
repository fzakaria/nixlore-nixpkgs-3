From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Tue, 22 Oct 2019 11:27:13 +0000
Message-ID: <70980.c544917185@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-544917185
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems I fixed it by overriding `python` for `pkgs.libselinux`:
```
λ which python3
/nix/store/swy0p01xr0wyh907d67hkxr1g0kngcpn-python3-3.7.4/bin/python3
λ python3
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import selinux
>>> selinux
<module 'selinux' from '/nix/store/y2qfmd4yyx3jp0zbqiwh7x3mjnz6k3hg-libselinux-2.9-py/lib/python3.7/site-packages/selinux/__init__.py'>
```
This is what I have added to my `shell.nix`:
```nix
  libselinuxPythonBindings =
    (((pkgs.python37Packages.toPythonModule (pkgs.libselinux.override {
      python = pkgs.python37;
    })).overrideAttrs (super: {
      meta = super.meta // {
        outputsToInstall = [ "py" ];
      };
    })).override {
      enablePython = true;
    }).py;
  pythonWithSelinuxBindings = pkgs.python37.withPackages (_: [ libselinuxPythonBindings ]);
```
And added `pythonWithSelinuxBindings` to the `buildInputs`.
