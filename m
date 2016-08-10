From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven can't be used directly
Date: Wed, 10 Aug 2016 01:41:38 +0000
Message-ID: <17603.c238743391@nixpkgs.nixlore.dev>
In-Reply-To: <17603@nixpkgs.nixlore.dev>
References: <17603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17603#issuecomment-238743391
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you do `mvn -v` and see if Maven picks up what the wrapper sets or what your JAVA_HOME is?
My output is like this and works just fine:

```
~> echo $JAVA_HOME
/nix/store/2wpybw1df139dc366ra8qc3i2g3whfd5-openjdk-8u102b04/lib/openjdk
~> cat $(which mvn)
#! /nix/store/d44582rghk696yw704sh5nbvbpnm69iv-bash-4.3-p42/bin/bash -e
export JAVA_HOME="/nix/store/2wpybw1df139dc366ra8qc3i2g3whfd5-openjdk-8u102b04"
exec /nix/store/idqkpb1dx3544nlp9y948bvbipnd2gzs-apache-maven-3.3.9/maven/bin/mvn "${extraFlagsArray[@]}" "$@"
~> mvn -v
Apache Maven 3.3.9 (bb52d8502b132ec0a5a3f4c09453c07478323dc5; 2015-11-10T16:41:47+00:00)
Maven home: /nix/store/idqkpb1dx3544nlp9y948bvbipnd2gzs-apache-maven-3.3.9/maven
Java version: 1.8.0_102, vendor: Oracle Corporation
Java home: /nix/store/2wpybw1df139dc366ra8qc3i2g3whfd5-openjdk-8u102b04/lib/openjdk/jre
Default locale: en_US, platform encoding: UTF-8
OS name: "linux", version: "4.7.0", arch: "amd64", family: "unix"
```

Edit: I just ran a small Maven project myself and it works fine for me... Curious...
