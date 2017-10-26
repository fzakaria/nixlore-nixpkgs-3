From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem using SWT with
Date: Thu, 26 Oct 2017 13:52:20 +0000
Message-ID: <30826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30826
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run an SWT java app using nixpkg's OpenJDK from IntelliJ's run dialog, I get the following error:
```
/nixenv/brandon/JDK/bin/java -javaagent:/nix/store/irl7vpgswq7gl840w5z90k65j6hqbi6p-idea-local/idea-IU-172.4343.14/lib/idea_rt.jar=34273:/nix/store/irl7vpgswq7gl840w5z90k65j6hqbi6p-idea-local/idea-IU-172.4343.14/bin -Dfile.encoding=UTF-8 -classpath  ...
Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons: 
	no swt-pi-gtk-4528 in java.library.path
	no swt-pi-gtk in java.library.path
	/home/brandon/.swt/lib/linux/x86_64/libswt-pi-gtk-4528.so: libXtst.so.6: cannot open shared object file: No such file or directory
	Can't load library: /home/brandon/.swt/lib/linux/x86_64/libswt-pi-gtk.so

	at org.eclipse.swt.internal.Library.loadLibrary(Unknown Source)
	at org.eclipse.swt.internal.Library.loadLibrary(Unknown Source)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(Unknown Source)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Unknown Source)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Unknown Source)
	at org.eclipse.swt.widgets.Display.<clinit>(Unknown Source)
	at edu.cornell.ansci.dairy.econ.ui.MainWindow$.main(MainWindow.scala:176)
	at edu.cornell.ansci.dairy.econ.ui.MainWindow.main(MainWindow.scala)
```
When I run the app with Zulu's OpenJDK instead I get a similar error but for a different library:
```
/usr/lib/jvm/zulu-8-amd64/bin/java -javaagent:/nix/store/irl7vpgswq7gl840w5z90k65j6hqbi6p-idea-local/idea-IU-172.4343.14/lib/idea_rt.jar=41147:/nix/store/irl7vpgswq7gl840w5z90k65j6hqbi6p-idea-local/idea-IU-172.4343.14/bin -Dfile.encoding=UTF-8 -classpath ...
Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons: 
	no swt-pi-gtk-4528 in java.library.path
	no swt-pi-gtk in java.library.path
	/home/brandon/.swt/lib/linux/x86_64/libswt-pi-gtk-4528.so: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
	Can't load library: /home/brandon/.swt/lib/linux/x86_64/libswt-pi-gtk.so

	at org.eclipse.swt.internal.Library.loadLibrary(Unknown Source)
	at org.eclipse.swt.internal.Library.loadLibrary(Unknown Source)
	at org.eclipse.swt.internal.gtk.OS.<clinit>(Unknown Source)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Unknown Source)
	at org.eclipse.swt.internal.Converter.wcsToMbcs(Unknown Source)
	at org.eclipse.swt.widgets.Display.<clinit>(Unknown Source)
	at edu.cornell.ansci.dairy.econ.ui.MainWindow$.main(MainWindow.scala:176)
	at edu.cornell.ansci.dairy.econ.ui.MainWindow.main(MainWindow.scala)

```
### Steps to reproduce

I'm not exactly sure: I could supply my dockerfile which has my nix environment, but the application itself is closed source for now - I suspect any SWT app would work as a suitable test, though.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ cat /etc/lsb-release 
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=16.04
DISTRIB_CODENAME=xenial
DISTRIB_DESCRIPTION="Ubuntu 16.04.3 LTS"
```
* Nix version: (run `nix-env --version`): `nix-env (Nix) 1.11.14`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user//nixenv/brandon/channels/’ does not exist, ignoring
"18.03pre118061.69607d7662"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30826
