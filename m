From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Mon, 05 Aug 2019 08:59:55 +0000
Message-ID: <65625.c518148983@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-518148983
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Ah cool. This is what I have so far: 

https://gist.github.com/JonathanReeve/f8168baf2e9415c3536a73affa7528b7 

But it seems like it's still failing, citing a missing `setuptools_scm`: 

```
distutils.errors.DistutilsError: Could not find suitable distribution for Requirement.parse('setuptools_scm')
builder for '/nix/store/5c17w7jv4ia1an0jm7i2i38h6pi9mqfx-python3.7-jsonschema-3.0.2.drv' failed with exit code 1
```
I tried adding that as a dependency everywhere I could think to. Should that be build separately, too?
