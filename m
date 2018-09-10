From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 10 Sep 2018 20:43:06 +0000
Message-ID: <38698.c420053956@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420053956
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed that we still have an unchecked TODO item: "Migrate all tests and NixOS modules to new API". Indeed modules like [`hydron`](https://github.com/NixOS/nixpkgs/blob/9a88df84997d0c6ba57132156ac5f22496535c1d/nixos/modules/services/web-servers/hydron.nix#L108) haven't been migrated yet.

Every module that revers to `config.services.postgresql.package` needs to replace that with:
```nix
if (config.services.postgresql.package != null) 
then config.services.postgresql.package 
else config.services.postgresql.packages.postgresql
```
This is quite cumbersome and error-prone to repeat everywhere.

@thoughtpolice may I propose that we turn the local variable [`postgresqlPackage`](https://github.com/NixOS/nixpkgs/blob/9a88df84997d0c6ba57132156ac5f22496535c1d/nixos/modules/services/databases/postgresql.nix#L18) into a [`readOnly`](https://github.com/NixOS/nixpkgs/blob/9a88df84997d0c6ba57132156ac5f22496535c1d/lib/options.nix#L22) (and possibly [`invisible`](https://github.com/NixOS/nixpkgs/blob/9a88df84997d0c6ba57132156ac5f22496535c1d/lib/options.nix#L21)) option of the `postgresql` module? Then other modules can refer to that option abstracting over the if..then..else.
