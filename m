From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default configurePhase fails if there is no configure script
Date: Tue, 26 Jan 2016 19:16:16 +0000
Message-ID: <12632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12632
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in current master.

The problem is that if there is no configure script and `$dontDisableStatic` is not set, or is set to false. Then the configurePhase hangs. This is because the `grep -q enable-static $configureScript;` becomes `grep -q enable-static` if `$configureScript` is not set. Thats just grep waiting on input that never arrives.

The generated configure phase looks as follows:

```
onfigurePhase is a function
configurePhase () 
{ 
    runHook preConfigure;
    if [ -z "$configureScript" -a -x ./configure ]; then
        configureScript=./configure;
    fi;
    if [ -z "$dontFixLibtool" ]; then
        find . -iname "ltmain.sh" | while read i; do
            echo "fixing libtool script $i";
            fixLibtool $i;
        done;
    fi;
    if [ -z "$dontAddPrefix" ]; then
        configureFlags="${prefixKey:---prefix=}$prefix $configureFlags";
    fi;
    if [ -z "$dontAddDisableDepTrack" ]; then
        if grep -q dependency-tracking $configureScript; then
            configureFlags="--disable-dependency-tracking $configureFlags";
        fi;
    fi;
    if [ -z "$dontDisableStatic" ]; then
        if grep -q enable-static $configureScript; then
            configureFlags="--disable-static $configureFlags";
        fi;
    fi;
    if [ -n "$configureScript" ]; then
        echo "configure flags: $configureFlags ${configureFlagsArray[@]}";
        $configureScript $configureFlags "${configureFlagsArray[@]}";
    else
        echo "no configure script, doing nothing";
    fi;
    runHook postConfigure
}

``
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12632
