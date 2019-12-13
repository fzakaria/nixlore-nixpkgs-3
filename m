From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Fri, 13 Dec 2019 15:24:32 +0000
Message-ID: <75054.rc357696499@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc357690123@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc357690123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357696499
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installFlags = [
> +    "PREFIX=${placeholder ''out''}"
> +    # As dupguru makefile is a little "broken" it installs python virtualenv on make install.
> +    "--assume-old=all" 
> +    "--assume-old=pyc"
> +  ];
> +
> +  doCheck = false;

Could you add it as a comment then?

```suggestion
  # TODO: package pytest-monkeyplus for running tests
  # https://github.com/NixOS/nixpkgs/pull/75054/files#r357690123
  doCheck = false;
```
