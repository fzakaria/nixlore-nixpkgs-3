From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xandikos: 0.1.0 -> 0.2.1
Date: Fri, 08 May 2020 17:37:12 +0000
Message-ID: <87272.rc422275113@nixpkgs.nixlore.dev>
In-Reply-To: <87272.patch.79df7e6d94d0@nixpkgs.nixlore.dev>
References: <87272@nixpkgs.nixlore.dev> <87272.patch.79df7e6d94d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87272#discussion_r422275113
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xandikos.nix b/nixos/tests/xandikos.nix
> @@ -28,7 +28,7 @@ import ./make-test-python.nix (
>                serverName = "xandikos.local";
>                basicAuth.xandikos = "snakeOilPassword";
>                locations."/xandikos/" = {
> -                proxyPass = "http://localhost:8080/";
> +                proxyPass = "http://localhost:8080/xandikos-prefix/";

Can we safeguard against this breaking change?
