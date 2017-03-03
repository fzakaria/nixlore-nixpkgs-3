From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: segfaults
Date: Fri, 03 Mar 2017 12:00:59 +0000
Message-ID: <23404.c283936739@nixpkgs.nixlore.dev>
In-Reply-To: <23404@nixpkgs.nixlore.dev>
References: <23404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23404#issuecomment-283936739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get a meaningful upstream bug report, you should generate a backtrace with debug symbols enabled

```
# configuration.nix
environment.systemPackages = [
  (sysdig.overrideDerivation (old: { dontStrip = true; }))
  # ...
];
```

```
$ ulimit -c unlimited 
$ sysdig # should generate a file named 'core' on segfault
$ gdb sysdig core
gdb> backtrace # this will generate the stacktrace where the crash happen.
```
