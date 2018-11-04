From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Sun, 04 Nov 2018 09:32:50 +0000
Message-ID: <30926.c435651539@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-435651539
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I posted this last year, Manager has been updated.

Now when you download the source package: https://d2ap5zrlkavzl7.cloudfront.net/18.11.5/manager-accounting.zip

You can see that its debian files state that its dependencies are now (the control file):

```
Depends: libc6 (>= 2.14), mono-runtime, mono-devel, libgtk3.0-cil, libwebkit2gtk-4.0-37
```

This is alot easier as now Nixpkgs has al l these dependencies.

* `libgtk3.0-cil` - https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtk-sharp/3.0.nix
* `libwebkit2gtk-4.0-37` - https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries/webkitgtk

However currently `libgtk3.0-cil` is marked as broken, so it won't be possible to use at this moment.

As a side note:

The `manager-accounting` that is being executed is a shell script inside `/opt/manager-accounting/manager-accounting`. The shell script uses the `cli` which is the common language infrastructure interpreter and calls the `/opt/manager-accounting/ManagerDesktop.exe`. I'm guessing we have the same issue when using the `ManagerServer.exe` as well. And we can expose both. And that's a PE32 executable GUI for MS Windows.

The whole source archive contains:

```
/debian
/opt
/usr
```

So when this gets turned into a derivation, something needs to use some sort of debian builder to build this. Something like `debhelper`. And a bunch of shell script paths needs to be rewritten.
