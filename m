From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Mon, 30 Mar 2020 21:52:33 +0000
Message-ID: <83072.c606271091@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-606271091
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build, as gradle tries to download things from the internet:

```
Here are the highlights of this release:
 - Incremental Groovy compilation
 - Groovy compile avoidance
 - Test fixtures for Java projects
 - Manage plugin versions via settings script

For more details see https://docs.gradle.org/5.6.4/release-notes.html

Starting a Gradle Daemon (subsequent builds will be faster)
> Task :resolveDeps FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':resolveDeps'.
> Could not resolve all files for configuration ':default'.
   > Could not resolve aopalliance:aopalliance:1.0.
     Required by:
         project :
      > No cached version of aopalliance:aopalliance:1.0 available for offline mode.
   > Could not resolve org.easymock:easymock:3.6.
     Required by:
         project :
      > No cached version of org.easymock:easymock:3.6 available for offline mode.
   > Could not resolve org.apache.commons:commons-pool2:2.6.0.
     Required by:
         project :
      > No cached version of org.apache.commons:commons-pool2:2.6.0 available for offline mode.
   > Could not resolve com.google.code.gson:gson:2.8.5.
     Required by:
         project :
      > No cached version of com.google.code.gson:gson:2.8.5 available for offline mode.
   > Could not resolve org.bigbluebutton:bbb-common-message_2.12:0.0.20-SNAPSHOT.
     Required by:
         project :
      > No cached version of org.bigbluebutton:bbb-common-message_2.12:0.0.20-SNAPSHOT available for offline mode.
   > Could not resolve org.bigbluebutton:bbb-apps-common_2.12:0.0.4-SNAPSHOT.
     Required by:
         project :
      > No cached version of org.bigbluebutton:bbb-apps-common_2.12:0.0.4-SNAPSHOT available for offline mode.
   > Could not resolve javax.servlet:servlet-api:2.5.
     Required by:
         project :
      > No cached version of javax.servlet:servlet-api:2.5 available for offline mode.
   > Could not resolve org.apache.mina:mina-core:2.0.19.
     Required by:
         project :
      > No cached version of org.apache.mina:mina-core:2.0.19 available for offline mode.
   > Could not resolve org.apache.mina:mina-integration-beans:2.0.19.
     Required by:
         project :
      > No cached version of org.apache.mina:mina-integration-beans:2.0.19 available for offline mode.
   > Could not resolve org.apache.mina:mina-integration-jmx:2.0.19.
     Required by:
         project :
      > No cached version of org.apache.mina:mina-integration-jmx:2.0.19 available for offline mode.
   > Could not resolve org.springframework:spring-web:4.3.12.RELEASE.
     Required by:
         project :
      > No cached version of org.springframework:spring-web:4.3.12.RELEASE available for offline mode.
   > Could not resolve org.springframework:spring-beans:4.3.12.RELEASE.
     Required by:
         project :
      > No cached version of org.springframework:spring-beans:4.3.12.RELEASE available for offline mode.
   > Could not resolve org.springframework:spring-context:4.3.12.RELEASE.
     Required by:
         project :
      > No cached version of org.springframework:spring-context:4.3.12.RELEASE available for offline mode.
   > Could not resolve org.springframework:spring-core:4.3.12.RELEASE.
     Required by:
         project :
      > No cached version of org.springframework:spring-core:4.3.12.RELEASE available for offline mode.
   > Could not resolve ch.qos.logback:logback-core:1.2.3.
     Required by:
         project :
      > No cached version of ch.qos.logback:logback-core:1.2.3 available for offline mode.
   > Could not resolve ch.qos.logback:logback-classic:1.2.3.
     Required by:
         project :
      > No cached version of ch.qos.logback:logback-classic:1.2.3 available for offline mode.
   > Could not resolve org.slf4j:log4j-over-slf4j:1.7.25.
     Required by:
         project :
      > No cached version of org.slf4j:log4j-over-slf4j:1.7.25 available for offline mode.
   > Could not resolve org.slf4j:jcl-over-slf4j:1.7.25.
     Required by:
         project :
      > No cached version of org.slf4j:jcl-over-slf4j:1.7.25 available for offline mode.
   > Could not resolve org.slf4j:jul-to-slf4j:1.7.25.
     Required by:
         project :
      > No cached version of org.slf4j:jul-to-slf4j:1.7.25 available for offline mode.
   > Could not resolve org.springframework:spring-aop:4.3.12.RELEASE.
     Required by:
         project :
      > No cached version of org.springframework:spring-aop:4.3.12.RELEASE available for offline mode.
   > Could not resolve org.apache.commons:commons-lang3:3.7.
     Required by:
         project :
      > No cached version of org.apache.commons:commons-lang3:3.7 available for offline mode.

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 3s
1 actionable task: 1 executed
builder for '/nix/store/5vmqycfcy0fg294wggwm3n8837jhsfdm-bigbluebutton-2.2.2.drv' failed with exit code 1
```

One (ugly) way around it might be a fixed-output derivation (given gradle's output is stable) - see `mxisd` for some inspiration.
