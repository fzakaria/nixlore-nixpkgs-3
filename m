From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/magnetico: fixes
Date: Sat, 26 Oct 2019 10:06:03 +0000
Message-ID: <72012.rc339294692@nixpkgs.nixlore.dev>
In-Reply-To: <72012.patch.f6a8eb2d00cd@nixpkgs.nixlore.dev>
References: <72012@nixpkgs.nixlore.dev> <72012.patch.f6a8eb2d00cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72012#discussion_r339294692
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/magnetico.nix b/nixos/tests/magnetico.nix
> @@ -21,8 +22,8 @@ import ./make-test.nix ({ pkgs, ...} : {
>        startAll;
>        $machine->waitForUnit("magneticod");
>        $machine->waitForUnit("magneticow");
> -      $machine->succeed("${pkgs.curl}/bin/curl -u user:password http://localhost:8080");
> -      $machine->succeed("${pkgs.curl}/bin/curl -u user:wrongpwd http://localhost:8080") =~ "Unauthorised." or die;
> +      $machine->succeed("${pkgs.curl}/bin/curl -u user:password http://localhost:8081");

This could be `web.port` variable for consistency.
