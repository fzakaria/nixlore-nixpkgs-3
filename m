From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: refactor
Date: Thu, 17 Dec 2015 20:20:30 +0000
Message-ID: <11191.c165571820@nixpkgs.nixlore.dev>
In-Reply-To: <11191@nixpkgs.nixlore.dev>
References: <11191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11191#issuecomment-165571820
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cursory test would be to just run `gradle` and see if it's actually gradle that has been run and you're not seeing the java help screen. You can see that by looking for the gradle version string.
If you want to add a unit test for gradle, you could try to replicate the following shell session:

``` sh
$ git clone https://github.com/spring-guides/gs-gradle.git
$ cd gs-gradle/initial
$ gradle build
# ignore gradle output
$ java -cp build/classes/main hello.HelloWorld
Hello World! # look for this output
```

When you see that last `Hello World!` output string, you know that gradle has successfully compiled spring's getting-started project, so that java could run it.
