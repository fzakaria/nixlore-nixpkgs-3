From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm8: 19.1.1 -> 19.2.1
Date: Sun, 24 Nov 2019 17:14:34 +0000
Message-ID: <72331.c557908544@nixpkgs.nixlore.dev>
In-Reply-To: <72331@nixpkgs.nixlore.dev>
References: <72331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72331#issuecomment-557908544
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully got all the polyglots working with Darwin, it's quite invasive, becuase the changes to libdispatch, which is required by System framework, requires absolutely everything to be rebuilt. Also I needed to add Java frameworks which weren't implemented.

Anyway, a quick question, I'm back on linux verifying that everything still works as expected, but I'm encountering

```
these derivations will be built:
  /nix/store/qppx0ipxy1w2vc9ggd3glg9q73ansab6-graal-19.2.1.drv
building '/nix/store/qppx0ipxy1w2vc9ggd3glg9q73ansab6-graal-19.2.1.drv'...
/nix/store/30b80ymkvhryc8kkifc93psy7mppwz3q-jvmci-19.3-b04/nix-support/setup-hook: line 1: JAVA_HOME: unbound variable
builder for '/nix/store/qppx0ipxy1w2vc9ggd3glg9q73ansab6-graal-19.2.1.drv' failed with exit code 1
error: build of '/nix/store/qppx0ipxy1w2vc9ggd3glg9q73ansab6-graal-19.2.1.drv' failed
```

Which is strange since the setup-hook is everywhere the same for java

```
$ cat /nix/store/30b80ymkvhryc8kkifc93psy7mppwz3q-jvmci-19.3-b04/nix-support/setup-hook
if [ -z "$JAVA_HOME" ]; then export JAVA_HOME=/nix/store/30b80ymkvhryc8kkifc93psy7mppwz3q-jvmci-19.3-b04; fi
```

I'm super happy to see it working on darwin after 24 days of struggling.

Could you start @GrahamcOfBorg @volth ? This JAVA_HOME error is most likely some strangeness happening for me locally.
