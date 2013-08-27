From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update CUDA Toolkit to 5.5
Date: Tue, 27 Aug 2013 11:59:12 +0000
Message-ID: <870.c23330090@nixpkgs.nixlore.dev>
In-Reply-To: <870@nixpkgs.nixlore.dev>
References: <870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/870#issuecomment-23330090
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just after I pushed I noticed that the java stuff crash (missing libjli.so):

```
$ ./result/bin/nvvp
/nix/store/ljlsn3sgfwvhlcaqzb3kpz5j8dbfkfwp-cudatoolkit-5.5.22/libnvvp//../jre/bin/java: error while loading shared libraries: libjli.so: cannot open shared object file: No such file or directory
Nvvp:
JVM terminated. Exit code=127
```

The missing library is located here:

```
$ find result/ -name libjli.so
result/jre/lib/amd64/jli/libjli.so
```

Quick fix around that with LD_LIBRARY_PATH results in more missing libraries:

```
$ LD_LIBRARY_PATH=./result/jre/lib/amd64/jli ./result/bin/nvvp
Nvvp:
An error has occurred. See the log file
/home/bfo/nvvp_workspace/.metadata/.log.
```

And that log is:

```
$ cat /home/bfo/nvvp_workspace/.metadata/.log
!SESSION 2013-08-27 13:55:23.847 -----------------------------------------------
eclipse.buildId=unknown
java.version=1.7.0_07
java.vendor=Oracle Corporation
BootLoader constants: OS=linux, ARCH=x86_64, WS=gtk, NL=en_US
Command-line arguments:  -os linux -ws gtk -arch x86_64 -data @user.home/nvvp_workspace

!ENTRY org.eclipse.osgi 4 0 2013-08-27 13:55:25.813
!MESSAGE Application error
!STACK 1
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons: 
        /home/bfo/.eclipse/org.eclipse.platform_3.8_614253851/configuration/org.eclipse.osgi/bundles/148/1/.cp/libswt-pi-gtk-3836.so: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
        no swt-pi-gtk in java.library.path
        Can't load library: /home/bfo/.swt/lib/linux/x86_64/libswt-pi-gtk-3836.so
        Can't load library: /home/bfo/.swt/lib/linux/x86_64/libswt-pi-gtk.so
        /home/bfo/.swt/lib/linux/x86_64/libswt-pi-gtk-3836.so: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
[...]
```

So... this java stuff needs some work :-)
