From: "janchochol" <janchochol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven seems to fork with the jre instead of the jdk
Date: Wed, 31 Jul 2019 07:23:36 +0000
Message-ID: <21275.c516730844@nixpkgs.nixlore.dev>
In-Reply-To: <21275@nixpkgs.nixlore.dev>
References: <21275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21275#issuecomment-516730844
X-GitHub-Login: janchochol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, there I faced same issue.
I looks, like it properly works with JDK 11.
Only difference is slight change in directory structure for JDK 8 and JDK 11:
```
$ find /nix/store/gzixa5nj9bgz3sn2sj9qg53hm27wi0ka-openjdk-11.0.3-ga/ -name tzdb.dat
/nix/store/gzixa5nj9bgz3sn2sj9qg53hm27wi0ka-openjdk-11.0.3-ga/lib/openjdk/lib/tzdb.dat
```
```
$ find /nix/store/mv2pihf17dq4inv2s7ndqj5jc0q0m83j-openjdk-8u212-ga/ -name tzdb.dat
/nix/store/mv2pihf17dq4inv2s7ndqj5jc0q0m83j-openjdk-8u212-ga/lib/openjdk/jre/lib/tzdb.dat
```

When I tries in my project:
```
mvn -Djava.home=/nix/store/mv2pihf17dq4inv2s7ndqj5jc0q0m83j-openjdk-8u212-ga test
```
It complained:
```
Exception in thread "main" java.lang.Error: java.io.FileNotFoundException: /nix/store/mv2pihf17dq4inv2s7ndqj5jc0q0m83j-openjdk-8u212-ga/lib/tzdb.dat (No such file or directory)
```

So I think, that Maven wrongly guesses ``java.home`` due to fact, that some files were under ``jre`` subdirectory.

Nevertheless is seems working under JDK 11.
