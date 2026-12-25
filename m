From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: 2.1.14 -> 2.1.16
Date: Fri, 25 Dec 2026 15:42:42 +0000
Message-ID: <592171.rc5055845987@nixpkgs.nixlore.dev>
In-Reply-To: <592171.rc5051871360@nixpkgs.nixlore.dev>
References: <592171@nixpkgs.nixlore.dev> <592171.rc5051871360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592171#discussion_r5055845987
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
> @@ -9,24 +9,28 @@
> [...]
> +  libz,
>  }:
>  
>  let
> -  version = "2.1.14";
> +  version = "2.1.16";
>  
>    jdk = zulu25.override { enableJavaFX = true; };

It fails without the override:
```
10:41:19.242 ERROR [JavaFXApplication.launch] b.d.DesktopExecutable: Uncaught exception: java.lang.RuntimeException: java.lang.UnsatisfiedLinkError: no glass in java.library.path: /nix/store/sb5jybgifn92l0r4i07hcj1pf9gar66d-cups-2.4.20-lib/lib:/nix/store/xczxw5b4id054yzma9s89wk0pbc1l28s-cairo-1.18.6/lib:/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib:/nix/store/hrxfhna48l18gwqvfpq4g6njsdx2rrqx-gtk+3-3.24.52/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib:/nix/store/k684bpm81gh634g6sij0cv3gmym92s0l-v4l-utils-1.32.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:300)
	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:292)
	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:162)
	at com.sun.javafx.application.LauncherImpl.startToolkit(LauncherImpl.java:651)
	at com.sun.javafx.application.LauncherImpl.launchApplication1(LauncherImpl.java:671)
	at com.sun.javafx.application.LauncherImpl.lambda$launchApplication$2(LauncherImpl.java:196)
	at java.base/java.lang.Thread.run(Thread.java:1474)
Caused by: java.lang.UnsatisfiedLinkError: no glass in java.library.path: /nix/store/sb5jybgifn92l0r4i07hcj1pf9gar66d-cups-2.4.20-lib/lib:/nix/store/xczxw5b4id054yzma9s89wk0pbc1l28s-cairo-1.18.6/lib:/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib:/nix/store/hrxfhna48l18gwqvfpq4g6njsdx2rrqx-gtk+3-3.24.52/lib:/nix/store/4xqn7w1bzyqq6sbdwsa2kq6718vj9f6g-gcc-16.2.0-lib/lib:/nix/store/k684bpm81gh634g6sij0cv3gmym92s0l-v4l-utils-1.32.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2285)
	at java.base/java.lang.Runtime.loadLibrary0(Runtime.java:822)
	at java.base/java.lang.System.loadLibrary(System.java:1686)
	at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:170)
	at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:58)
	at com.sun.glass.ui.Application.loadNativeLibrary(Application.java:112)
	at com.sun.glass.ui.Application.loadNativeLibrary(Application.java:120)
	at com.sun.glass.ui.gtk.GtkApplication.lambda$static$1(GtkApplication.java:88)
	at java.base/java.security.AccessController.doPrivileged(AccessController.java:74)
	at com.sun.glass.ui.gtk.GtkApplication.<clinit>(GtkApplication.java:87)
	at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication(GtkPlatformFactory.java:40)
	at com.sun.glass.ui.Application.run(Application.java:146)
	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:290)
	... 6 common frames omitted
```
