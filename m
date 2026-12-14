From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gradle: make Java use the IPv4 stack on darwin
Date: Mon, 14 Dec 2026 09:26:05 +0000
Message-ID: <602002.c7693751505@nixpkgs.nixlore.dev>
In-Reply-To: <602002@nixpkgs.nixlore.dev>
References: <602002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602002#issuecomment-7693751505
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602002`
Commit: `894c9f66d0f08e112058649e52f053fdf7b72507`

---
### `aarch64-darwin`

  ❌ 13 packages failed to build:

- ghidra
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- key
- ghidra-extensions.sleighdevtools
- diffoscope

  ✅ 80 packages built:

- alda
- fastddsgen
- armitage
- apkeditor
- context-mapper-cli
- gradle (gradle_8)
- gradle_9
- groovy-language-server
- gpx-animator
- bandcamp-collection-downloader
- batik
- jextract
- apksigner
- java-hamcrest
- json2cdn
- jspecify
- junit_4
- keyboard-layout-editor
- kotlin-language-server
- hk
- experienced-pixel-dungeon
- marytts
- ktfmt
- mindustry-server
- keyspersecond
- keycloakPlugins.apple-identity-provider-keycloak
- freerouting
- libeufin
- pdftk
- pdfchain
- openrocket
- jmeter
- procyon
- modrinth-app-unwrapped
- pkl-lsp
- pakku
- apksigcopier
- modrinth-app
- nextflow
- pkl
- nf-test
- plantuml
- python314Packages.sphinxcontrib-plantuml
- python313Packages.sphinxcontrib-plantuml
- rat-king-adventure
- rkpd2
- rhino
- runelite
- shattered-pixel-dungeon
- python313Packages.plantuml-markdown
- fdroidserver
- shorter-pixel-dungeon
- python314Packages.plantuml-markdown
- python313Packages.mkdocs-build-plantuml-plugin
- signaturepdf
- simple-binary-encoding
- signal-cli
- scli
- slimevr-server
- python314Packages.mkdocs-build-plantuml-plugin
- structurizr-cli
- smithy-language-server
- summoning-pixel-dungeon
- tower-pixel-dungeon
- smithy-cli
- umple
- python314Packages.apksigtool
- vscode-extensions.jebbs.plantuml
- python313Packages.apksigtool
- traccar
- stirling-pdf-desktop
- stirling-pdf-free
- jadx
- tests.pkgs-lib.formats-tests
- python313Packages.apksigcopier
- stirling-pdf
- python314Packages.apksigcopier
- tests.pkgs-lib.formats
- umple-lsp
- apkleaks

---

Error logs: `aarch64-darwin`

ghidra
<pre>2026-12-14T09:17:38.476+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [981691ba-6008-4553-991d-618a7c6d2e76 port:49257, addresses:[localhost/127.0.0.1]]
2026-12-14T09:17:38.476+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=76ea5bcc-a42a-44d8-bb81-dd9445964861,javaHome=/nix/store/7s1y54nkmq74xrlgjbfj8940i4ixkvvh-zulu-ca-jdk-25.0.5.1/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-5865-1256571143/tmp.fXslajtLgC/daemon,pid=6149,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-5865-1256571143/tmp.F0jrqmncHf/keystore,-Djavax.net.ssl.trustStorePassword=2CK4SQB2CZHIUZGL,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-12-14T09:17:38.477+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [981691ba-6008-4553-991d-618a7c6d2e76 port:49257, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=76ea5bcc-a42a-44d8-bb81-dd9445964861,javaHome=/nix/store/7s1y54nkmq74xrlgjbfj8940i4ixkvvh-zulu-ca-jdk-25.0.5.1/Library/Java/JavaVirtualMachines/zulu-25.jdk/Contents/Home,javaVersion=25,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/var/nix/builds/nix-5865-1256571143/tmp.fXslajtLgC/daemon,pid=6149,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx2G,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/var/nix/builds/nix-5865-1256571143/tmp.F0jrqmncHf/keystore,-Djavax.net.ssl.trustStorePassword=2CK4SQB2CZHIUZGL,-Duser.country=US,-Duser.language=en,-Duser.variant]
2026-12-14T09:17:38.480+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-12-14T09:17:38.483+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-12-14T09:17:38.483+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-12-14T09:17:38.485+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
2026-12-14T09:17:38.485+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
2026-12-14T09:17:38.486+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
2026-12-14T09:17:38.486+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.
2026-12-14T09:17:38.491+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] stopOnExpiration() called on daemon
2026-12-14T09:17:38.493+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] awaitExpiration() called on daemon
2026-12-14T09:17:38.494+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonStateCoordinator] daemon is running. Sleeping until state changes.----- End of the daemon log -----

* Try:
&gt; Run with --stacktrace option to get the stack trace.
&gt; Run with --info or --debug option to get more log output.
&gt; Run with --scan to get full insights from a Build Scan (powered by Develocity).
&gt; Get more help at https://help.gradle.org.</pre>

key
<pre>        at org.slf4j.LoggerFactory.getProvider(LoggerFactory.java:511)
        at org.slf4j.LoggerFactory.getILoggerFactory(LoggerFactory.java:497)
        at org.slf4j.LoggerFactory.getLogger(LoggerFactory.java:446)
        at org.slf4j.LoggerFactory.getLogger(LoggerFactory.java:472)
        at de.uka.ilkd.key.core.Main.&lt;clinit&gt;(Main.java:58)
Caused by: java.lang.RuntimeException: java.nio.file.FileSystemException: /./.key: Operation not permitted
        at de.uka.ilkd.key.settings.PathConfig.&lt;clinit&gt;(PathConfig.java:169)
        ... 23 more
Caused by: java.nio.file.FileSystemException: /./.key: Operation not permitted
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:100)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileSystemProvider.createDirectory(UnixFileSystemProvider.java:462)
        at java.base/java.nio.file.Files.createDirectory(Files.java:700)
        at java.base/java.nio.file.Files.createAndCheckIsDirectory(Files.java:808)
        at java.base/java.nio.file.Files.createDirectories(Files.java:794)
        at de.uka.ilkd.key.settings.PathConfig.getWritingPaths(PathConfig.java:187)
        at de.uka.ilkd.key.settings.PathConfig.setBaseKeyConfigDir(PathConfig.java:175)
        at de.uka.ilkd.key.settings.PathConfig.&lt;clinit&gt;(PathConfig.java:165)
        ... 23 more</pre>

diffoscope
<pre>rootdir: /nix/var/nix/builds/nix-6741-3443660063/diffoscope-342
configfile: pytest.ini
collected 764 items / 1 error / 18 deselected / 746 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/comparators/test_berkeley_db.py ____________
tests/comparators/test_berkeley_db.py:59: in &lt;module&gt;
    @skip_unless_tool_is_at_most(&quot;db_dump&quot;, db_version, &quot;6.0&quot;)
     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/utils/tools.py:139: in skip_unless_tool_is_at_most
    actual_ver = actual_ver()
                 ^^^^^^^^^^^^
tests/comparators/test_berkeley_db.py:41: in db_version
    return out.decode(&quot;UTF-8&quot;).split()[2].replace(&quot;:&quot;, &quot;&quot;)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   IndexError: list index out of range
=========================== short test summary info ============================
ERROR tests/comparators/test_berkeley_db.py - IndexError: list index out of range
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 2.86s ========================</pre>
