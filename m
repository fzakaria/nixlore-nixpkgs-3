From: "rdesfo" <rdesfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seccomp profiles are not supported on this docker daemon
Date: Sun, 02 Apr 2017 00:53:26 +0000
Message-ID: <24550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24550
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to use seccomp profiles with docker

## Steps to reproduce

### download default seccomp profile and try to run it

``` sh
wget https://raw.githubusercontent.com/docker/docker/master/profiles/seccomp/default.json -O /tmp/default.json 2>&1 

--2017-04-01 12:45:58--  https://raw.githubusercontent.com/docker/docker/master/profiles/seccomp/default.json
Resolving raw.githubusercontent.com (raw.githubusercontent.com)... 151.101.116.133
Connecting to raw.githubusercontent.com (raw.githubusercontent.com)|151.101.116.133|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 14152 (14K) [text/plain]
Saving to: ‘/tmp/default.json’

     0K .......... ...                                        100%  473K=0.03s

2017-04-01 12:45:58 (473 KB/s) - ‘/tmp/default.json’ saved [14152/14152]

$ docker run --rm  --security-opt seccomp=/tmp/default.json alpine sh

/nix/store/kdq94vmln4ybyxs86wjp85gb2pfaf261-docker-17.03.0-ce/libexec/docker/docker:
Error response from daemon: linux seccomp: seccomp profiles are not supported on this daemon, you cannot specify a custom seccomp profile.
```

### check kernel to see if =CONFIG_SECCOMP= is enabled

``` sh
zcat /proc/config.gz | grep SECCOMP

: CONFIG_HAVE_ARCH_SECCOMP_FILTER=y
: CONFIG_SECCOMP_FILTER=y
: CONFIG_SECCOMP=y
```
### check process is sandboxed by seccomp

``` sh
$ for i in $(ps -aux | grep [d]ocker | awk '{print $2}'); do grep -r Seccomp /proc/$i/status; done
: Seccomp:	0
: Seccomp:	0
: Seccomp:	0
```

## Technical details

``` sh
$ nixos-version
17.09pre104652.08c87ee (Hummingbird)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24550
