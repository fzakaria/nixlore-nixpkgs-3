From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Thu, 27 Aug 2015 07:15:45 +0000
Message-ID: <4855.c135317816@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135317816
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A data point, how the Buildroot embedded build system solve this:

Buildroot has two types of dependencies, one for normal dependencies (for the target architecture) and one for the (build) host. Both go into the same dependency list:

```
# libfoo.mk
LIBFOO_DEPENDENCIES = host-libaaa libbbb
...
```

The package "expression" for libaaa (a Makefile snippet) decides what type of packages are created:

```
# libaaa.mk
... metadata and dependency info
$(eval $(autotools-package))  # create a normal (target) package
$(eval $(host-autotools-package))  # also create a build host package
```

I like the explicitness of this approach. I'd like to see this in nixpkgs:

```
  buildInputs = [ libfoo.hostDrv libbbb ];
```
