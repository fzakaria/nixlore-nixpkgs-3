From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cooldict: init at unstable-2019-10-29
Date: Tue, 10 Sep 2019 17:21:27 +0000
Message-ID: <68428.rc322866969@nixpkgs.nixlore.dev>
In-Reply-To: <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
References: <68428@nixpkgs.nixlore.dev> <68428.patch.e4b89d6a4166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68428#discussion_r322866969
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cooldict/default.nix b/pkgs/development/python-modules/cooldict/default.nix
> @@ -0,0 +1,24 @@
> +{ ana
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

you should try to avoid importing pkgs, it's a good way to prevent accidental closure bloat.
```suggestion
, lib
```
