From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvs: Distinguish between `extraBuildInputs` and `extraNativeBuildInputs`
Date: Thu, 17 Aug 2017 00:39:19 +0000
Message-ID: <28304.c322937079@nixpkgs.nixlore.dev>
In-Reply-To: <28304@nixpkgs.nixlore.dev>
References: <28304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28304#issuecomment-322937079
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, ok now I see why the hack was needed (which is really difficult since it's one commit doing a multitude of things). But that now means this:

````
nix-repl> hello.nativeBuildInputs
[ «derivation /nix/store/bcfkyf6bhssxd2vzwgzmsbn7b5b9rpxc-patchelf-0.9.drv» «derivation /nix/store/4wnshnz9wwanpfzcrdd76rri7pyqn9sk-paxctl-0.9.drv» /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/move-docs.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/compress-man-pages.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/strip.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/patch-shebangs.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/audit-tmpdir.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/multiple-outputs.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/move-sbin.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/move-lib64.sh /home/tmtynkky/opt/nixpkgs/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh «derivation /nix/store/d35pgh1lcg5nm0x28d899pxj30b8c9b2-gcc-wrapper-6.4.0.drv» ]
````
... which seems highly undesirable.
