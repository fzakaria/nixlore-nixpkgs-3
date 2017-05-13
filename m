From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-pytest-xdist: disable tests on darwin
Date: Sat, 13 May 2017 06:03:24 +0000
Message-ID: <25725.rc116351684@nixpkgs.nixlore.dev>
In-Reply-To: <25725.patch.fac85d44ef31@nixpkgs.nixlore.dev>
References: <25725@nixpkgs.nixlore.dev> <25725.patch.fac85d44ef31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25725#discussion_r116351684
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ execnet ];
> +
> +  prePatch = ''
> +    rm testing/acceptance_test.py testing/test_remote.py testing/test_slavemanage.py
> +  '';
> +
> +  checkPhase = ''
> +    py.test

In pytest runner you can disable tests like this:

```
py.test -k "not test_foo and not test_bar"
```
