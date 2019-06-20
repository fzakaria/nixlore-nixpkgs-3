From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx11: init at 11.0.3+1
Date: Thu, 20 Jun 2019 18:29:42 +0000
Message-ID: <63574.c504133730@nixpkgs.nixlore.dev>
In-Reply-To: <63574@nixpkgs.nixlore.dev>
References: <63574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63574#issuecomment-504133730
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this on unstable:

```
these derivations will be built:
  /nix/store/ijfad24igcym0pd3abll40i1ysbzaaj1-openjfx-modular-sdk-11.0.3-11.0.3+1.drv
building '/nix/store/ijfad24igcym0pd3abll40i1ysbzaaj1-openjfx-modular-sdk-11.0.3-11.0.3+1.drv'...
unpacking sources
unpacking source archive /nix/store/ak9da97df7sfmkjhlfn65dkyj3478v6r-11.0.3+1.tar.gz
source root is rt-11.0.3+1
setting SOURCE_DATE_EPOCH to timestamp 1555071855 of file rt-11.0.3+1/tools/scripts/whatChanged
patching sources
configuring
no configure script, doing nothing
building

Welcome to Gradle 4.10.3!

Here are the highlights of this release:
 - Incremental Java compilation by default
 - Periodic Gradle caches cleanup
 - Gradle Kotlin DSL 1.0-RC6
 - Nested included builds
 - SNAPSHOT plugin versions in the `plugins {}` block

For more details see https://docs.gradle.org/4.10.3/release-notes.html

WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by org.codehaus.groovy.reflection.CachedClass (file:/nix/store/ch67lqkmfmbg7y12wqi3dzxc42nphifx-gradle-4.10.3/lib/gradle/lib/groovy-all-2.4.15.jar) to method java.lang.Object.finalize()
WARNING: Please consider reporting this to the maintainers of org.codehaus.groovy.reflection.CachedClass
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release
> Task :buildSrc:compileJava NO-SOURCE

> Task :buildSrc:compileGroovy
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by org.codehaus.groovy.reflection.CachedClass (file:/nix/store/ch67lqkmfmbg7y12wqi3dzxc42nphifx-gradle-4.10.3/lib/gradle/lib/groovy-all-2.4.15.jar) to method java.lang.Object.finalize()
WARNING: Please consider reporting this to the maintainers of org.codehaus.groovy.reflection.CachedClass
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release

> Task :buildSrc:processResources NO-SOURCE
> Task :buildSrc:classes
> Task :buildSrc:jar
> Task :buildSrc:assemble
> Task :buildSrc:compileTestJava NO-SOURCE
> Task :buildSrc:compileTestGroovy NO-SOURCE
> Task :buildSrc:processTestResources NO-SOURCE
> Task :buildSrc:testClasses UP-TO-DATE
> Task :buildSrc:test NO-SOURCE
> Task :buildSrc:check UP-TO-DATE
> Task :buildSrc:build

> Configure project :
*****************************************************************
Unsupported gradle version 4.10.3 in use.
Only version 4.8 is supported. Use this version at your own risk
*****************************************************************
gradle.gradleVersion: 4.10.3
OS_NAME: linux
OS_ARCH: amd64
JAVA_HOME: /nix/store/xdliin147xw3868k0z1qi3qcq6hrn6a2-openjdk-bootstrap/lib/openjdk
JDK_HOME: /nix/store/xdliin147xw3868k0z1qi3qcq6hrn6a2-openjdk-bootstrap/lib/openjdk
java.runtime.version: 10-internal+0-adhoc..jdk10u-jdk-1046
java version: 10
java build number: 0
jdk.runtime.version: 10-internal+0-adhoc..jdk10u-jdk-1046
jdk version: 10
jdk build number: 0
minimum jdk version: 10
minimum jdk build number: 46
HAS_JAVAFX_MODULES: false
HAS_UNSUPPORTED_DESKTOP: false
STUB_RUNTIME: /nix/store/xdliin147xw3868k0z1qi3qcq6hrn6a2-openjdk-bootstrap/lib/openjdk
CONF: Release
NUM_COMPILE_THREADS: 16
COMPILE_TARGETS: linux
COMPILE_FLAGS_FILES: buildSrc/linux.gradle
HUDSON_JOB_NAME: not_hudson
HUDSON_BUILD_NUMBER: 0000
PROMOTED_BUILD_NUMBER: 0
PRODUCT_NAME: OpenJFX
RELEASE_VERSION: 11.0.3
RELEASE_SUFFIX: -internal
RELEASE_VERSION_SHORT: 11.0.3-internal
RELEASE_VERSION_LONG: 11.0.3-internal+0-2019-06-20-182840
RELEASE_VERSION_PADDED: 11.0.3.0
MAVEN_VERSION: 11.0.3-internal+0-2019-06-20-182840
UPDATE_STUB_CACHE: false
Building Webkit configuration /Release/ into /build/rt-11.0.3+1/modules/javafx.web/build/linux
module: project ':apps' (buildModule=NO)
module: project ':base' (buildModule=YES)
module: project ':controls' (buildModule=YES)
module: project ':fxml' (buildModule=YES)
module: project ':fxpackager' (buildModule=NO)
module: project ':fxpackagerservices' (buildModule=NO)
module: project ':graphics' (buildModule=YES)
module: project ':media' (buildModule=YES)
module: project ':swing' (buildModule=YES)
module: project ':swt' (buildModule=NO)
module: project ':systemTests' (buildModule=NO)
module: project ':web' (buildModule=YES)

> Task :verifyJava
> Task :base:processVersionInfo

> Task :base:compileJava
Note: Some input files use or override a deprecated API.
Note: Recompile with -Xlint:deprecation for details.
Note: Some input files use unchecked or unsafe operations.
Note: Recompile with -Xlint:unchecked for details.

> Task :base:processResources NO-SOURCE
> Task :base:classes
> Task :base:jar SKIPPED
> Task :base:assemble UP-TO-DATE
> Task :buildModuleBaseLinux
> Task :graphics:generateGrammarSource FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Could not resolve all files for configuration ':graphics:antlr'.
> Could not resolve org.antlr:antlr-complete:3.5.2.
  Required by:
      project :graphics
   > Could not resolve org.antlr:antlr-complete:3.5.2.
      > Could not get resource 'http://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/ivy.xml'.
         > Could not GET 'http://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/ivy.xml'.
            > download.eclipse.org: Name or service not known

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.

* Get more help at https://help.gradle.org

Deprecated Gradle features were used in this build, making it incompatible with Gradle 5.0.
Use '--warning-mode all' to show the individual deprecation warnings.
See https://docs.gradle.org/4.10.3/userguide/command_line_interface.html#sec:command_line_warnings

BUILD FAILED in 23s
5 actionable tasks: 5 executed
builder for '/nix/store/ijfad24igcym0pd3abll40i1ysbzaaj1-openjfx-modular-sdk-11.0.3-11.0.3+1.drv' failed with exit code 1
error: build of '/nix/store/ijfad24igcym0pd3abll40i1ysbzaaj1-openjfx-modular-sdk-11.0.3-11.0.3+1.drv' failed
```

does this require stuff from master? It doesn't look like it...
