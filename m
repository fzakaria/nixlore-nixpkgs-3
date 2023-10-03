From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neo4j permissions fail on config, log, and data directories
Date: Tue, 03 Oct 2023 13:52:22 +0000
Message-ID: <21688.c1745025941@nixpkgs.nixlore.dev>
In-Reply-To: <21688@nixpkgs.nixlore.dev>
References: <21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21688#issuecomment-1745025941
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a similar error on 23.05 branch, with the following config:

```nix
{ config, pkgs, ... }: {
  services.neo4j = {
    enable = true;
  };
}
```

Here is the traceback:

```
Directories in use:
home:         /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j
config:       /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/conf
logs:         /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/logs
plugins:      /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/plugins
import:       /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/import
data:         /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/data
certificates: /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/certificates
licenses:     /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/licenses
run:          /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/run
Starting Neo4j.
Executing command line: /nix/store/k0wfgwiz9m6zzjwxq462brwpjflgrh20-openjdk-11.0.19+7/lib/openjdk/bin/java -cp /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/plugins/*:/nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/conf/*:/nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/lib/* -XX:+UseG1GC -XX:-OmitStackTraceInFastThrow -XX:+AlwaysPreTouch -XX:+UnlockExperimentalVMOptions -XX:+TrustFinalNonStaticFields -XX:+DisableExplicitGC -XX:MaxInlineLevel=15 -XX:-UseBiasedLocking -Djdk.nio.maxCachedBufferSize=262144 -Dio.netty.tryReflectionSetAccessible=true -Djdk.tls.ephemeralDHKeySize=2048 -Djdk.tls.rejectClientInitiatedRenegotiation=true -XX:FlightRecorderOptions=stackdepth=256 -XX:+UnlockDiagnosticVMOptions -XX:+DebugNonSafepoints -Dlog4j2.disable.jmx=true -Dfile.encoding=UTF-8 org.neo4j.server.CommunityEntryPoint --home-dir=/nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j --config-dir=/nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/conf
org.neo4j.server.startup.BootFailureException: Unexpected error while starting. Aborting. FileSystemException : /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/run/neo4j.pid: Read-only file system
	at org.neo4j.server.startup.ProcessManager.run(ProcessManager.java:209)
	at org.neo4j.server.startup.BootloaderOsAbstraction.console(BootloaderOsAbstraction.java:74)
	at org.neo4j.server.startup.UnixBootloaderOs.console(UnixBootloaderOs.java:57)
	at org.neo4j.server.startup.Bootloader.console(Bootloader.java:151)
	at org.neo4j.server.startup.Neo4jCommand$Console.call(Neo4jCommand.java:56)
	at org.neo4j.server.startup.Neo4jCommand$Console.call(Neo4jCommand.java:47)
	at picocli.CommandLine.executeUserObject(CommandLine.java:1953)
	at picocli.CommandLine.access$1300(CommandLine.java:145)
	at picocli.CommandLine$RunLast.executeUserObjectOfLastSubcommandWithSameParent(CommandLine.java:2352)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2346)
	at picocli.CommandLine$RunLast.handle(CommandLine.java:2311)
	at picocli.CommandLine$AbstractParseResultHandler.execute(CommandLine.java:2179)
	at picocli.CommandLine.execute(CommandLine.java:2078)
	at org.neo4j.server.startup.Neo4jCommand.main(Neo4jCommand.java:166)
Caused by: java.nio.file.FileSystemException: /nix/store/b6dgxh8yjqxwsrw8ichqz625w6xqc60s-neo4j-4.4.11/share/neo4j/run/neo4j.pid: Read-only file system
	at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:100)
	at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
	at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:116)
	at java.base/sun.nio.fs.UnixFileSystemProvider.newByteChannel(UnixFileSystemProvider.java:219)
	at java.base/java.nio.file.spi.FileSystemProvider.newOutputStream(FileSystemProvider.java:478)
	at java.base/java.nio.file.Files.newOutputStream(Files.java:220)
	at java.base/java.nio.file.Files.write(Files.java:3425)
	at org.neo4j.server.startup.PidFileHelper.storePid(PidFileHelper.java:56)
	at org.neo4j.server.startup.ProcessManager.storePid(ProcessManager.java:292)
	at org.neo4j.server.startup.ProcessManager.run(ProcessManager.java:172)
	... 13 more
```
