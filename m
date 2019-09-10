From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openjdk: enable bootstrapping on ARM
Date: Tue, 10 Sep 2019 17:17:28 +0000
Message-ID: <65247.c530035638@nixpkgs.nixlore.dev>
In-Reply-To: <65247@nixpkgs.nixlore.dev>
References: <65247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65247#issuecomment-530035638
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR broke all gradle-based packages, specifically commit de5e65ad8054276a7c43b603ea491ba65db81547 (found by bisecting).

I am getting this error:

```
> Task :PD-classes:compileJava FAILED

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':PD-classes:compileJava'.
> Could not find tools.jar. Please check that /nix/store/6l52g0dy4v2wrxjwrphcsl7wzf3brb9w-openjdk-8u212-ga-jre/lib/openjdk/jre contains a valid JDK installation.
```

For some reason gradle seems to use the jre instead of the jdk regardless of the `java` parameter.
