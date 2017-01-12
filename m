From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [wip] Add pyobjc to nixpkgs
Date: Thu, 12 Jan 2017 08:37:43 +0000
Message-ID: <21829.rc95743466@nixpkgs.nixlore.dev>
In-Reply-To: <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
References: <21829@nixpkgs.nixlore.dev> <21829.patch.28e7f556ce22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21829#discussion_r95743466
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +        description = "Wrappers for the framework ${_name} on Mac OS X";
> +        maintainers = [ stdenv.lib.maintainers.matthewbauer ];
> +        license = stdenv.lib.licenses.mit;
> +      };
> +    };
> +
> +  frameworks = rec { # 3.1.1 corresponds to SDK 10.9 because we only have CF 10.9
> +    Accounts = buildPyObjcFramework "Accounts" "3.1.1" "1jgasyz88mhl58ks1k06qqxd6ifzbkcjkir6ny0hjr6vc07lk99h" [ Cocoa ];

How do you deal with updates of these packages? Do you edit these hashes manually or automatically?
