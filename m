From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: use buildPythonPackage
Date: Fri, 13 May 2016 09:52:20 +0000
Message-ID: <15362.c219000644@nixpkgs.nixlore.dev>
In-Reply-To: <15362@nixpkgs.nixlore.dev>
References: <15362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15362#issuecomment-219000644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that wxPython 2.8 is linked to two versions of libgobject:

```
freddy@fr-laptop:/nix/store/zbl20prds56bv2yfg9992x2575vi2fn3-python2.7-wxPython-2.8.12.1/lib/python2.7/site-packages/wx-2.8-gtk2-unicode/wx$ ldd _core_.so | grep libgobject
        libgobject-2.0.so.0 => not found
        libgobject-2.0.so.0 => /nix/store/40pvvzrgmq59av93g6sgycpy16d7sqjj-glib-2.48.0/lib/libgobject-2.0.so.0 (0x00007f9e8d213000)
```

This is not the case with 3.0.

I also tried with a copy of wxPython from the GitHub repo
https://github.com/wxWidgets/wxPython/archive/wxPy-2.8.12.1.tar.gz
but that file seemed to miss a folder
`error: package directory 'wx/lib/agw' does not exist`
