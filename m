From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectlibre: init at 1.6.2
Date: Wed, 13 Dec 2017 07:42:48 +0000
Message-ID: <24466.c351309349@nixpkgs.nixlore.dev>
In-Reply-To: <24466@nixpkgs.nixlore.dev>
References: <24466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24466#issuecomment-351309349
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running with empty PATH reveals some missing dependencies:

```
$ PATH= ./result/bin/projectlibre 
./result/bin/projectlibre: line 85: uname: No such file or directory
./result/bin/projectlibre: line 171: java: No such file or directory
Java auto-detection...
Checking java
./result/bin/projectlibre: line 124: rm: No such file or directory
./result/bin/projectlibre: line 127: cat: No such file or directory
./result/bin/projectlibre: line 127: awk: No such file or directory
    Java version:  ./result/bin/projectlibre: line 136: sed: No such file or directory
./result/bin/projectlibre: line 137: sed: No such file or directory
./result/bin/projectlibre: line 137: awk: No such file or directory
NOK
Java not found or incorrect version.
Please install OpenJDK, Oracle JRE 1.6+ or set JAVA_HOME environment variable if it's already installed.
```

Also, the path to java seems to be stored in ~/.projectlibre/run.conf. I'm not sure if that path gets updated on every run, but just in case, I'd pass only program names to projectlibre, instead of full nix store paths. (Or else things may break when updating / garbage collecting.) 

Injecting ```export "PATH=${jre}/bin:${coreutils}/bin:${which}/bin:\$PATH"``` into the startup script should suffice. (Adding "impure" $PATH to the end because projectlibre may want to start your $BROWSER.)

Lastly, @mogria, would you mind interactively rebasing the PR so that the commit sequence is:
1. add license
2. add maintainer
3. add package

Thanks!
