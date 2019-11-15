From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.2.1 -> 13.5.0
Date: Fri, 15 Nov 2019 00:27:00 +0000
Message-ID: <73255.rc346613112@nixpkgs.nixlore.dev>
In-Reply-To: <73255.rc345683140@nixpkgs.nixlore.dev>
References: <73255@nixpkgs.nixlore.dev> <73255.rc345683140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73255#discussion_r346613112
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19798,9 +19798,7 @@ in
>  
>    mediainfo-gui = callPackage ../applications/misc/mediainfo-gui { };
>  
> -  # mediathekview needs JavaFX, which currently only is available inside OracleJRE
> -  # we might be able to get rid of it, as soon as we have an OpenJRE with OpenJFX included
> -  mediathekview = callPackage ../applications/video/mediathekview { jre = oraclejre; };
> +  mediathekview = callPackage ../applications/video/mediathekview { jre = openjdk11; };

openjdk11.jre doesn't seem to exist. adoptopenjdk-jre-bin throws an exeception:
````
./result/bin/mediathek
. Portable Mode: false
. Programmstart: 15.11.2019 01:24:57
. Version: 13.5.0
. Verzeichnis Einstellungen: /home/addy/.mediathek3
Loading library prism_es2 from resource failed: java.lang.UnsatisfiedLinkError: /home/addy/.openjfx/cache/13/libprism_es2.so: libGL.so.1: cannot open shared object file: No such file or directory
java.lang.UnsatisfiedLinkError: /home/addy/.openjfx/cache/13/libprism_es2.so: libGL.so.1: cannot open shared object file: No such file or directory
	at java.base/java.lang.ClassLoader$NativeLibrary.load0(Native Method)
	at java.base/java.lang.ClassLoader$NativeLibrary.load(Unknown Source)
	at java.base/java.lang.ClassLoader$NativeLibrary.loadLibrary(Unknown Source)
	at java.base/java.lang.ClassLoader.loadLibrary0(Unknown Source)
	at java.base/java.lang.ClassLoader.loadLibrary(Unknown Source)
	at java.base/java.lang.Runtime.load0(Unknown Source)
	at java.base/java.lang.System.load(Unknown Source)
	at com.sun.glass.utils.NativeLibLoader.installLibraryFromResource(NativeLibLoader.java:214)
	at com.sun.glass.utils.NativeLibLoader.loadLibraryFromResource(NativeLibLoader.java:194)
	at com.sun.glass.utils.NativeLibLoader.loadLibraryInternal(NativeLibLoader.java:135)
	at com.sun.glass.utils.NativeLibLoader.loadLibrary(NativeLibLoader.java:53)
	at com.sun.prism.es2.ES2Pipeline.lambda$static$0(ES2Pipeline.java:68)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at com.sun.prism.es2.ES2Pipeline.<clinit>(ES2Pipeline.java:50)
	at java.base/java.lang.Class.forName0(Native Method)
	at java.base/java.lang.Class.forName(Unknown Source)
	at com.sun.prism.GraphicsPipeline.createPipeline(GraphicsPipeline.java:218)
	at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.init(QuantumRenderer.java:91)
	at com.sun.javafx.tk.quantum.QuantumRenderer$PipelineRunnable.run(QuantumRenderer.java:124)
	at java.base/java.lang.Thread.run(Unknown Source)
Exception in thread "main" java.lang.UnsupportedOperationException: Internal Error
	at com.sun.glass.ui.gtk.GtkApplication.lambda$new$6(GtkApplication.java:189)
	at java.base/java.security.AccessController.doPrivileged(Native Method)
	at com.sun.glass.ui.gtk.GtkApplication.<init>(GtkApplication.java:171)
	at com.sun.glass.ui.gtk.GtkPlatformFactory.createApplication(GtkPlatformFactory.java:41)
	at com.sun.glass.ui.Application.run(Application.java:144)
	at com.sun.javafx.tk.quantum.QuantumToolkit.startup(QuantumToolkit.java:280)
	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:269)
	at com.sun.javafx.application.PlatformImpl.startup(PlatformImpl.java:158)
	at javafx.embed.swing.JFXPanel.initFx(JFXPanel.java:241)
	at javafx.embed.swing.JFXPanel.<init>(JFXPanel.java:257)
	at mediathek.Main.initializeJavaFX(Main.java:302)
	at mediathek.Main.main(Main.java:272)
````
