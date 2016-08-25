From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rc: init at 1.7.4
Date: Thu, 25 Aug 2016 15:24:15 +0000
Message-ID: <17947.c242427790@nixpkgs.nixlore.dev>
In-Reply-To: <17947@nixpkgs.nixlore.dev>
References: <17947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17947#issuecomment-242427790
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two false negatives:
1. Darwin successfully builds and installs the binary but fails for some unknown reason:

```
Done. Your build exited with 0.

/Users/travis/build.sh: line 109: shell_session_update: command not found
```
1. One of the instances tries to pull and build openjdk ?!

```
/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00/jdk/src/share/classes/com/sun/management/HotSpotDiagnosticMXBean.java:52: warning - Tag @see: reference not found: ManagementFactory#getPlatformMXBeans(Class)
1 warning
make: *** [/tmp/nix-build-openjdk-8u122b00.drv-0/jdk8u-jdk8u122-b00//make/Main.gmk:160: docs-only] Error 2
builder for â€˜/nix/store/wawhv7f072f79h8byniipfwfh81806w6-openjdk-8u122b00.drvâ€™ failed with exit code 2
```

(EDIT) I've also just found out the _--prefix=_ configureFlag isn't necessary so I've taken it out and pushed. Thrown in gnu's line editing library (readline) as the default for Tab auto-completion and correct handling of quoted filenames.
