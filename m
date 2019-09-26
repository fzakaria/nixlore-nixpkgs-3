From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyway: 5.2.4 -> 6.1.0
Date: Thu, 26 Sep 2019 17:50:08 +0000
Message-ID: <69561.r293897400@nixpkgs.nixlore.dev>
In-Reply-To: <69561@nixpkgs.nixlore.dev>
References: <69561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69561#pullrequestreview-293897400
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't merge, regression:
```
# master
$ ./result/bin/flyway --help
... usage statement ...

# PR
$ ./results/flyway/bin/flyway --help
Exception in thread "main" java.lang.NoClassDefFoundError: org/fusesource/jansi/AnsiConsole
        at org.flywaydb.commandline.ColorizedConsoleLog.install(ColorizedConsoleLog.java:32)
        at org.flywaydb.commandline.ConsoleLogCreator.createLogger(ConsoleLogCreator.java:45)
        at org.flywaydb.core.api.logging.LogFactory.getLog(LogFactory.java:80)
        at org.flywaydb.core.internal.util.ClassUtils.<clinit>(ClassUtils.java:35)
        at org.flywaydb.core.internal.util.FeatureDetector.isSlf4jAvailable(FeatureDetector.java:91)
        at org.flywaydb.core.internal.logging.LogCreatorFactory.getLogCreator(LogCreatorFactory.java:39)
        at org.flywaydb.core.api.logging.LogFactory.getLog(LogFactory.java:77)
        at org.flywaydb.core.internal.util.FeatureDetector.<clinit>(FeatureDetector.java:25)
        at org.flywaydb.core.internal.logging.LogCreatorFactory.getLogCreator(LogCreatorFactory.java:35)
        at org.flywaydb.core.api.logging.LogFactory.getLog(LogFactory.java:77)
        at org.flywaydb.commandline.Main.initLogging(Main.java:59)
        at org.flywaydb.commandline.Main.main(Main.java:69)
Caused by: java.lang.ClassNotFoundException: org.fusesource.jansi.AnsiConsole
        at java.net.URLClassLoader.findClass(URLClassLoader.java:382)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:424)
        at sun.misc.Launcher$AppClassLoader.loadClass(Launcher.java:349)
        at java.lang.ClassLoader.loadClass(ClassLoader.java:357)
        ... 12 more
```
