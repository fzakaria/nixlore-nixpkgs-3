From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: clean up
Date: Thu, 21 Nov 2019 01:02:24 +0000
Message-ID: <73841.c556721875@nixpkgs.nixlore.dev>
In-Reply-To: <73841@nixpkgs.nixlore.dev>
References: <73841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73841#issuecomment-556721875
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add a timeout argument to `nixosTests.installed-tests`? Or add `meta` argument and merge that? Or merge everything but the explicit arguments ([NixOS/rfcs#58](https://github.com/NixOS/rfcs/pull/58) would help)?

Well we do have `testRunnerFlags` which is a blanket of simplicity, but then this could turn into adding one for every option
```
-d, --dir                   Only run tests from these dirs (default: all system data dirs)
-l, --list                  List matching tests
-p, --parallel=PROC         Specify parallelization to PROC processors; 0 will be dynamic)
--first-root=PROC           Only use first entry in XDG_DATA_DIRS
-L, --log-directory=DIR     Create a subdirectory with test logs
--report-directory=DIR      Create a subdirectory per failing test in DIR
--status=yes/no/auto        Output status information
--log-msgid=MSGID           Log unique message with id MSGID=MESSAGE
-t, --timeout=TIMEOUT       Cancel test after timeout seconds; defaults to 5 minutes
```

Not sure what would be better.

> Also I looked at adding sysprof-capture, but `sysprof`’s closure is just huge. Another candidate for scalpel.

It seems you can configure the build to just be sysprof-capture
* https://gitlab.gnome.org/GNOME/sysprof/blob/master/meson_options.txt#L6
