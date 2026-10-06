From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 06 Oct 2026 12:36:14 +0000
Message-ID: <560645.rc4195300871@nixpkgs.nixlore.dev>
In-Reply-To: <560645.patch.dc81998c3327@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev> <560645.patch.dc81998c3327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#discussion_r4195300871
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006123614.g4U2l5L0QF1YSmPo2J-5t4hbWINAPC7hYvLJfkvmbWA@z>

> diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
> @@ -66,6 +67,9 @@ buildPythonPackage rec {
>      # Tests don't play nice with pytest-xdist
>      "tests/test_typing.py"
>      # Sensitive to formatter versions
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    # docs formatting checks diverge from committed examples on slow hardware

This here, or more generally the entire commit 9663211bcb2eef0075c1c6b596060bcddf4e6cdc should be dropped.

*Edit*: don't drop the disabling of tests, drop the change. The test is already disabled for all platforms on current *staging*.
