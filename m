From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maven can't be used directly
Date: Wed, 10 Aug 2016 05:32:35 +0000
Message-ID: <17603.c238769940@nixpkgs.nixlore.dev>
In-Reply-To: <17603@nixpkgs.nixlore.dev>
References: <17603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17603#issuecomment-238769940
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.

```
Apache Maven 3.3.9 (bb52d8502b132ec0a5a3f4c09453c07478323dc5; 2015-11-10T08:41:47-08:00)
Maven home: /nix/store/w8fynhmbl79zlybpmwb1s5cw41wbfgiw-apache-maven-3.3.9/maven
Java version: 1.8.0_76, vendor: Oracle Corporation
Java home: /nix/store/s8arhzg4k4d0xx14j4qgi9crasbfh5qd-openjdk-8u76b00/lib/openjdk/jre
Default locale: en_US, platform encoding: UTF-8
OS name: "linux", version: "4.4.11", arch: "amd64", family: "unix"
```

Here's the thing: my ad hoc solution was to copy $(which mvn) into the working directory and edit the JAVA_HOME line, which then let me build.

It's not a small project, but how far do you get with Singularity?

Re: "using Maven like this" - I'm not using this to actually build a nix expression for release, but rather to set up my dev environment to build this one project. Maybe I'd have better luck simply installing maven into my user environment? Still, part of the goal here was to get more experience building single-project nix expressions and using nix-shell to develop.
