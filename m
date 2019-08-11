From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d impure? copied package don't work
Date: Sun, 11 Aug 2019 14:08:05 +0000
Message-ID: <66471.c520231247@nixpkgs.nixlore.dev>
In-Reply-To: <66471@nixpkgs.nixlore.dev>
References: <66471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66471#issuecomment-520231247
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i run the package from unstable on stable, i get the same error:

```
[davidak@X230:~]$ nix run -f channel:nixos-unstable sweethome3d.application
[113 copied (464.8 MiB), 139.9 MiB DL]

[davidak@X230:~]$ sweethome3d 
Exception in thread "main" java.lang.reflect.InvocationTargetException
	at sun.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
	at sun.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
	at sun.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
	at java.lang.reflect.Method.invoke(Method.java:498)
	at com.eteks.sweethome3d.SweetHome3DBootstrap.main(Unknown Source)
Caused by: java.lang.UnsatisfiedLinkError: /tmp/extension8491416013782226237.so: libXxf86vm.so.1: cannot open shared object file: No such file or directory
	at java.lang.ClassLoader$NativeLibrary.load(Native Method)
...
```
(but it will hopefully work on the imac when i copy it there again)
