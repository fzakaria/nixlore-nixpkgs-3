From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ant: missing dependency on JRE, needed at runtime
Date: Tue, 16 Sep 2014 02:13:01 +0000
Message-ID: <4105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4105
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/apache-ant/default.nix.

It has a pretty hefty "launcher" script that calls `readlink -f` (and `dirname`) without referencing coreutils. Since the native `readlink` on Mac OS doesn't support `-f`, the script fails at startup. If you fix that, you get something like:

```
Unable to locate an executable at "/System/Library/Frameworks/JavaVM.framework/Versions/A/bin/java" (-1)
```

What confuses me more is that the launcher seems to deliberately go out of its way to find a `jvm` the hard way, without having the expression itself depend on java. I'm not sure why that's a good idea in nix, but given that @edolstra maintains it, I feel like I must be missing something.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4105
