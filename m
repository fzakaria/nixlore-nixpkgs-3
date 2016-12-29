From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Thu, 29 Dec 2016 08:39:26 +0000
Message-ID: <21398.rc94112278@nixpkgs.nixlore.dev>
In-Reply-To: <21398.patch.f66bef78d49f@nixpkgs.nixlore.dev>
References: <21398@nixpkgs.nixlore.dev> <21398.patch.f66bef78d49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398#discussion_r94112278
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/voltron/default.nix b/pkgs/development/python-modules/voltron/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    };
> +    # fails in tests.gdb_cli_tests.test_disassemble
> +    # and because of wrong lldb version, mitigated in sed below
> +    doCheck = false;
> +    # $HOME is by default not a valid dir, so we have to set that too
> +    # https://github.com/NixOS/nixpkgs/issues/12591
> +    # taken from the voltron .travis.yml
> +    checkPhase = ''

```
postPatch = ''
```
