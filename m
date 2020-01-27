From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests: Port more tests
Date: Mon, 27 Jan 2020 09:34:31 +0000
Message-ID: <78556.rc371136389@nixpkgs.nixlore.dev>
In-Reply-To: <78556.patch.8f6f418e424d@nixpkgs.nixlore.dev>
References: <78556@nixpkgs.nixlore.dev> <78556.patch.8f6f418e424d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78556#discussion_r371136389
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ihatemoney.nix b/nixos/tests/ihatemoney.nix
> @@ -1,13 +1,5 @@
> -{ system ? builtins.currentSystem

There seem to be changes missing in all-tests.nix:

```
% nix-build -A nixosTests.ihatemoney
error: attempt to call something which is not a function but a set, at /home/julian/src/own/nixpkgs/nixos/tests/all-tests.nix:18:20 

```
