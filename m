From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Tue, 22 Oct 2019 11:10:43 +0000
Message-ID: <70980.c544911703@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-544911703
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By writing this:
```nix
  libselinuxWithPythonBindings =
    (((pkgs.pythonPackages.toPythonModule pkgs.libselinux).overrideAttrs (super: {
      meta = super.meta // {
        outputsToInstall = [ "py" ];
      };
    })).override {
      enablePython = true;
      inherit (pkgs.python);
    }).py;
```
It seems I've got some python bindings but for python2:
```
# /nix/store/jxr1h4bf7mlyrqsai5j0i635dndi6x2w-libselinux-2.9-py/lib/python2.7/site-packages/selinux
λ ls
audit2why.so  __init__.py
```
