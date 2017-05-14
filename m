From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-pytest-xdist: disable tests on darwin
Date: Sun, 14 May 2017 11:29:58 +0000
Message-ID: <25725.rc116378521@nixpkgs.nixlore.dev>
In-Reply-To: <25725.rc116351684@nixpkgs.nixlore.dev>
References: <25725@nixpkgs.nixlore.dev> <25725.rc116351684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25725#discussion_r116378521
X-GitHub-Login: LnL7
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

It's about 10 test cases in total, I didn't want to disable them all separately.
