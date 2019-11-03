From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: fix gradlew-fdroid interpreter
Date: Sun, 03 Nov 2019 11:44:33 +0000
Message-ID: <71838.c549128460@nixpkgs.nixlore.dev>
In-Reply-To: <71838@nixpkgs.nixlore.dev>
References: <71838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71838#issuecomment-549128460
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like it could still use some love, it tries to install the gradle versions back into the store path

Some environment variables do help. This is kinda broken in gradlew-fdroid and I wonder if it should be "fixed" (worked around) in nixpkgs at all.

```
$ CACHEDIR=$HOME/.cache/fdroidserver GRADLE_VERSION_DIR=$HOME/.cache/fdroidserver/gradle ./result/bin/gradlew-fdroid --help
No suitable gradle version found - defaulting to 5.1.1
Running /home/woffs/.cache/fdroidserver/gradle/5.1.1/bin/gradle --help

USAGE: gradle [option...] [task...]

-?, -h, --help            Shows this help message.
[...]
```
