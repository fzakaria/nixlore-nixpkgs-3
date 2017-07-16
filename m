From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Sun, 16 Jul 2017 15:06:52 +0000
Message-ID: <27194.rc127608936@nixpkgs.nixlore.dev>
In-Reply-To: <27194.rc126288301@nixpkgs.nixlore.dev>
References: <27194@nixpkgs.nixlore.dev> <27194.rc126288301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194#discussion_r127608936
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/swing-use-gtk-jdk9.patch b/pkgs/development/compilers/openjdk/swing-use-gtk-jdk9.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/jdk/src/java.desktop/share/classes/javax/swing/UIManager.java	2016-07-26 00:41:37.000000000 +0300
> ++++ b/jdk/src/java.desktop/share/classes/javax/swing/UIManager.java	2016-10-02 22:46:01.890071761 +0300
> +@@ -607,11 +607,9 @@
> +         if (osType == OSInfo.OSType.WINDOWS) {
> +             return "com.sun.java.swing.plaf.windows.WindowsLookAndFeel";
> +         } else {
> +-            String desktop = AccessController.doPrivileged(new GetPropertyAction("sun.desktop"));
> +             Toolkit toolkit = Toolkit.getDefaultToolkit();

Maybe for 10 -- I'm sure the window for this sort of change for 9 is closed by now though.
