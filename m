From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cudatoolkit: add version 7.5
Date: Fri, 11 Sep 2015 14:55:06 +0000
Message-ID: <9797.c139567052@nixpkgs.nixlore.dev>
In-Reply-To: <9797@nixpkgs.nixlore.dev>
References: <9797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9797#issuecomment-139567052
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is one possibly relevant issue (for openjdk): https://bugs.openjdk.java.net/browse/JDK-7009152

I don't know which java cudatoolkit uses:

```
$ nix-build -A cudatoolkit75
$ ./result/jre/bin/java -version
java version "1.7.0_07"
Java(TM) SE Runtime Environment (build 1.7.0_07-b10)
Java HotSpot(TM) 64-Bit Server VM (build 23.3-b01, mixed mode)
```

They haven't changed the java version between cuda 7.0 and 7.5:

```
$ nix-build -A cudatoolkit7
$ ./result/jre/bin/java -version
java version "1.7.0_07"
Java(TM) SE Runtime Environment (build 1.7.0_07-b10)
Java HotSpot(TM) 64-Bit Server VM (build 23.3-b01, mixed mode)
```
