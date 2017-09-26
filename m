From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oraclejdk: add version 9
Date: Tue, 26 Sep 2017 14:25:13 +0000
Message-ID: <29693.c332215514@nixpkgs.nixlore.dev>
In-Reply-To: <29693@nixpkgs.nixlore.dev>
References: <29693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29693#issuecomment-332215514
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, ran a quick test:

```bash
λ ./result/bin/jshell
Sep 26, 2017 10:24:18 AM java.util.prefs.FileSystemPreferences$1 run
INFO: Created user preferences directory.
|  Welcome to JShell -- Version 9
|  For an introduction type: /help intro
jshell> System.getProperties()
$1 ==> {awt.toolkit=sun.awt.X11.XToolkit, java.specification.version=9, file.encoding.pkg=sun.io, sun.cpu.isalist=, sun.jnu.encoding=UTF-8, java.class.path=., java.vm.vendor=Oracle Corporation, sun.arch.data.model=64, java.vendor.url=http://java.oracle.com/, user.timezone=, os.name=Linux, java.vm.specification.version=9, sun.java.launcher=SUN_STANDARD, user.country=CA, sun.boot.library.path=/nix/store/ipjf3qapyhxgmd4gjp94r2yjz08zmrpr-oraclejdk-9/lib, sun.java.command=jdk.jshell.execution.RemoteExecutionControl 39571, jdk.debug=release, sun.cpu.endian=little, user.home=/home/nix, user.language=en, java.specification.vendor=Oracle Corporation, java.home=/nix/stor ... chine Specification, java.awt.printerjob=sun.print.PSPrinterJob, sun.os.patch.level=unknown, java.library.path=/run/opengl-driver/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib, java.vm.info=mixed mode, java.vendor=Oracle Corporation, java.vm.version=9+181, sun.io.unicode.encoding=UnicodeLittle, java.class.version=53.0}
```
