From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin: 1.14.0 -> 2.1.0
Date: Fri, 28 Feb 2020 09:53:11 +0000
Message-ID: <81278.c592437254@nixpkgs.nixlore.dev>
In-Reply-To: <81278@nixpkgs.nixlore.dev>
References: <81278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81278#issuecomment-592437254
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently in the process of testing the following:

- Linux, non-cuda:
    - [X] `python36Packages.tensorflow-bin` (_I've confirmed this works_)
    - [x] `python35Packages.tensorflow-bin` (_this **fails** because the tests fail for `opt_einsum-3.1.0`, which is a direct dependency of `tensorflow-bin`.  As far as I can tell, `opt_einsum-3.1.0` doesn't support python35.  I created an issue upstream_: https://github.com/dgasmith/opt_einsum/issues/126)
    - [x] `python27Packages.tensorflow-bin` (_this **fails** while running the tests for `google-auth-oauthlib-0.4.1`, which is a dependency of `tensorflow-tensorboard`, which is used by `tensorflow-bin`_)
