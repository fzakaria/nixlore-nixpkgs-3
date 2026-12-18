From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] optee: 4.7.0 -> 4.11.0, add riscv support
Date: Fri, 18 Dec 2026 01:48:03 +0000
Message-ID: <602133.rc4971810097@nixpkgs.nixlore.dev>
In-Reply-To: <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
References: <602133@nixpkgs.nixlore.dev> <602133.patch.dbcb63ce61b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602133#discussion_r4971810097
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218014803.jUpTY282wchg5SyrGTmuonZ6tjX2UpLF4F25iQoV9zk@z>

> diff --git a/pkgs/by-name/op/optee-test/package.nix b/pkgs/by-name/op/optee-test/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "optee-test";
> +  version = "4.11.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "OP-TEE";
> +    repo = "optee_test";
> +    rev = finalAttrs.version;

Prefer `tag = finalAttrs.version;` when fetching a tag, per https://github.com/NixOS/nixpkgs/blob/master/doc%2Fbuild-helpers%2Ffetchers.chapter.md#fetchgit-fetchgit
