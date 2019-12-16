From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 07:20:01 +0000
Message-ID: <75721.rc358080451@nixpkgs.nixlore.dev>
In-Reply-To: <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.patch.98d562f0b347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358080451
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -435,15 +435,15 @@ let
>        nodes.client2 = node "192.168.1.2";
>        testScript = { ... }:
>          ''
> -          startAll;
> +          start_all()
>  
>            # Wait for networking to be configured

all such comments would also be useful as subtests, because this way this explanation finds its way even into the output log and gives these actions context.
