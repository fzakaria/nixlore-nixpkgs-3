From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Tue, 19 Jan 2016 11:45:58 +0000
Message-ID: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running any Java application not defining its own look and feel, it’s LAF is the default, old blue one.

After explicitly passing `-Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel` to the JVM, as suggested by ArchWiki in https://wiki.archlinux.org/index.php/java#GTK_LookAndFeel, I’m getting `An error occurred: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel`.

In other distributions (Arch, Debian) passing the option works correctly → apps look like native GTK apps.

```
% nixos-version
16.03pre75174.d0e3cca (Emu)
```

Reproduce with:

```
% nix-shell -p jmeter -p gnome.gtk --run \
    '_JAVA_OPTIONS=-Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel jmeter' 
OpenJDK 64-Bit Server VM warning: ignoring option PermSize=64m; support was removed in 8.0
OpenJDK 64-Bit Server VM warning: ignoring option MaxPermSize=128m; support was removed in 8.0
Picked up _JAVA_OPTIONS: -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel
An error occurred: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel
(1)% 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12472
