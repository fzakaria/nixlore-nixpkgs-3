From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: fix pgjwt test
Date: Sun, 01 Oct 2017 07:42:56 +0000
Message-ID: <29927.rc142022842@nixpkgs.nixlore.dev>
In-Reply-To: <29927.patch.7d09fc6ea78a@nixpkgs.nixlore.dev>
References: <29927@nixpkgs.nixlore.dev> <29927.patch.7d09fc6ea78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29927#discussion_r142022842
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgjwt.nix b/nixos/tests/pgjwt.nix
> @@ -1,42 +1,43 @@
> [...]
> -  test = pkgs.writeText "test.sql" ''
> -    CREATE EXTENSION pgcrypto;
> -    CREATE EXTENSION pgjwt;
> -    select sign('{"sub":"1234567890","name":"John Doe","admin":true}', 'secret');
> -    select * from verify('eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIiwibmFtZSI6IkpvaG4gRG9lIiwiYWRtaW4iOnRydWV9.TJVA95OrM7E2cBab30RMHrHDcEfxjoYZgeFONFh7HgQ', 'secret');
> -  '';
> +  test = (pkgs.fetchurl {
> +    url = https://raw.githubusercontent.com/michelp/pgjwt/master/test.sql;

Refering to a specific commit seems more robust
