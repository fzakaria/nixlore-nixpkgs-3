From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 15:00:56 +0000
Message-ID: <75721.rc358280454@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358080451@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358080451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358280454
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

Subtests kind of "bundle" the outputs of groups of commands in a semantic group. Even in a test log it would be useful to see "oh, these lines are just for setup because the subtest says so".
You're right that setup is not really part of the test, but on the other hand it would be overkill to create even more library for such cases.

It's not a strong requirement that i would impose on anyone. But test logs *do* look much cleaner when they have most things in proper subtest groups.
