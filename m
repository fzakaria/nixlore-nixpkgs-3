From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Fri, 09 Sep 2016 21:23:37 +0000
Message-ID: <18454.c246044145@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-246044145
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @abuibrahim, thanks for your detailed report. I am getting slightly different results to you, so more investigation will be necessary.

```
$ nix-build
these derivations will be built:
  /nix/store/7jxmpnqgaz1xczd57pq6pqxv4jzjyisw-jquery-3.1.0.drv
  /nix/store/2x2lbxc196d4cac6gp2sj3a531y458si-bower-env.drv
  /nix/store/5n2fb24pxik0mg6rcx7wjxc7f9j3313j-bower_components-MyApp.drv
  /nix/store/j4i5ikjyhzmmxvjlwlzka8nq6hmd2pw5-MyApp.drv
building path(s) ‘/nix/store/jfhkyajsjmbjdrc7wyrikx8ayr94ald7-jquery-3.1.0’
building path(s) ‘/nix/store/cx7iz6prix1wzcg8y85n91j6q87q13pq-bower-env’
created 2 symlinks in user environment
building path(s) ‘/nix/store/ir1zjcxdp9cy71mr888kgiyv2pwx71dz-bower_components-MyApp’
bower jquery#*                  cached https://github.com/jquery/jquery-dist.git#3.1.0
bower jquery#*                 install jquery#3.1.0

jquery#3.1.0 bower_components/jquery
building path(s) ‘/nix/store/yqjx91myzmmr5vrsk5k6wxm525np3gvw-MyApp’

jquery#3.1.0 bower_components/jquery
building path(s) ‘/nix/store/yqjx91myzmmr5vrsk5k6wxm525np3gvw-MyApp’
unpacking sources
unpacking source archive /nix/store/7xhlr8iizliwjdh0sp8rnhzyvi7nc6n7-issue-18454
source root is issue-18454
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags: install    
make: *** No rule to make target 'install'.  Stop.
builder for ‘/nix/store/j4i5ikjyhzmmxvjlwlzka8nq6hmd2pw5-MyApp.drv’ failed with exit code 2
error: build of ‘/nix/store/j4i5ikjyhzmmxvjlwlzka8nq6hmd2pw5-MyApp.drv’ failed
```

In my environment (NixOS 16.09 channel), there was no hash mismatch.

```
$ nix-hash --base32 --type sha256 /nix/store/jfhkyajsjmbjdrc7wyrikx8ayr94ald7-jquery-3.1.0
1rh20xgppsm0vz3w1fgxqghdjlplnyw7hj0ak4i81df4xsdh1dka
```

Possibly something caused git to fail to download the jquery package.

If it silently fails producing an incorrect result, then that is a bug in bower2nix which could be reported at https://github.com/rvl/bower2nix/issues.
