From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextflow: 26.10.7 -> 26.10.8
Date: Mon, 14 Dec 2026 11:21:48 +0000
Message-ID: <601976.c7697070054@nixpkgs.nixlore.dev>
In-Reply-To: <601976@nixpkgs.nixlore.dev>
References: <601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601976#issuecomment-7697070054
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah good point. I wonder if the runner is just slow, and we're getting a race condition / timeout.

The build error for failing to connect to Gradle happens first, and then later the Gradle daemon actually starts.

```
  nextflow> FAILURE: Build failed with an exception.
  nextflow> 
  nextflow> * What went wrong:
  nextflow> Could not connect to the Gradle daemon.
  nextflow> Daemon uid: caeab779-9701-4b13-aba2-48103d81f8c8 with diagnostics:
  nextflow> Daemon pid: 5027
  nextflow>   log file: /nix/build/nix-3247-2918076921/tmp.AqhiPlVGTG/daemon/9.9.4/daemon-5027.out.log
  nextflow> ----- Last 20 lines from daemon log file - daemon-5027.out.log -----
  nextflow> 2026-12-13T20:33:07.622+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Is this a loopback interface? true
  nextflow> 2026-12-13T20:33:07.623+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Ignoring remote address on loopback interface /fe80:0:0:0:0:0:0:1%lo0
  nextflow> 2026-12-13T20:33:07.623+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /0:0:0:0:0:0:0:1%lo0
  nextflow> 2026-12-13T20:33:07.623+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.InetAddresses] Adding loopback address /127.0.0.1
  nextflow> 2026-12-13T20:33:07.671+0000 [INFO] [org.gradle.launcher.daemon.server.Daemon] start() called on daemon - DefaultDaemonContext[uid=caeab779-9701-4b13-aba2-48103d81f8c8,javaHome=/nix/store/fxkvm17mgns1gkcfv49alhjavw4sf1rp-zulu-ca-jdk-21.0.13.1/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3247-2918076921/tmp.AqhiPlVGTG/daemon,pid=5027,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3247-2918076921/tmp.7eySV6tHzm/keystore,-Djavax.net.ssl.trustStorePassword=EHX6W5362SVVPIWL,-Duser.country=US,-Duser.language=en,-Duser.variant]
  nextflow> 2026-12-13T20:33:07.679+0000 [DEBUG] [org.gradle.internal.remote.internal.inet.TcpIncomingConnector] Listening on [afc410f6-3519-4d3f-a4a8-13b8dcaf7443 port:49195, addresses:[localhost/127.0.0.1]].
  nextflow> 2026-12-13T20:33:07.691+0000 [DEBUG] [org.gradle.launcher.daemon.server.Daemon] Daemon starting at: Sun Dec 13 20:33:07 UTC 2026, with address: [afc410f6-3519-4d3f-a4a8-13b8dcaf7443 port:49195, addresses:[localhost/127.0.0.1]]
  nextflow> 2026-12-13T20:33:07.692+0000 [INFO] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertising the daemon address to the clients: [afc410f6-3519-4d3f-a4a8-13b8dcaf7443 port:49195, addresses:[localhost/127.0.0.1]]
  nextflow> 2026-12-13T20:33:07.692+0000 [DEBUG] [org.gradle.launcher.daemon.server.DaemonRegistryUpdater] Advertised daemon context: DefaultDaemonContext[uid=caeab779-9701-4b13-aba2-48103d81f8c8,javaHome=/nix/store/fxkvm17mgns1gkcfv49alhjavw4sf1rp-zulu-ca-jdk-21.0.13.1/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3247-2918076921/tmp.AqhiPlVGTG/daemon,pid=5027,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3247-2918076921/tmp.7eySV6tHzm/keystore,-Djavax.net.ssl.trustStorePassword=EHX6W5362SVVPIWL,-Duser.country=US,-Duser.language=en,-Duser.variant]
  nextflow> 2026-12-13T20:33:07.692+0000 [DEBUG] [org.gradle.launcher.daemon.registry.PersistentDaemonRegistry] Storing daemon address: [afc410f6-3519-4d3f-a4a8-13b8dcaf7443 port:49195, addresses:[localhost/127.0.0.1]], context: DefaultDaemonContext[uid=caeab779-9701-4b13-aba2-48103d81f8c8,javaHome=/nix/store/fxkvm17mgns1gkcfv49alhjavw4sf1rp-zulu-ca-jdk-21.0.13.1/Library/Java/JavaVirtualMachines/zulu-21.jdk/Contents/Home,javaVersion=21,javaVendor=Azul Systems, Inc.,daemonRegistryDir=/nix/build/nix-3247-2918076921/tmp.AqhiPlVGTG/daemon,pid=5027,idleTimeout=120000,priority=NORMAL,applyInstrumentationAgent=true,nativeServicesMode=ENABLED,daemonOpts=-Xmx4g,-Dfile.encoding=UTF-8,-Djavax.net.ssl.trustStore=/nix/build/nix-3247-2918076921/tmp.7eySV6tHzm/keystore,-Djavax.net.ssl.trustStorePassword=EHX6W5362SVVPIWL,-Duser.country=US,-Duser.language=en,-Duser.variant]
  nextflow> 2026-12-13T20:33:07.698+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.704+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.704+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.705+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Waiting to acquire exclusive lock on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.706+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Lock acquired on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.708+0000 [DEBUG] [org.gradle.cache.internal.DefaultFileLockManager] Releasing lock on daemon addresses registry.
  nextflow> 2026-12-13T20:33:07.708+0000 [LIFECYCLE] [org.gradle.launcher.daemon.server.Daemon] Daemon server started.

```
