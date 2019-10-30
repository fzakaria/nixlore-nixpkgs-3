From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 30 Oct 2019 15:13:56 +0000
Message-ID: <67187.rc340678424@nixpkgs.nixlore.dev>
In-Reply-To: <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev> <67187.patch.ccf836dd5208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#discussion_r340678424
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, gtest
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "tiledb";
> +  version = "1.6.2";
> +
> +  src = fetchgit {

please ue fetchFromGitHub, this will pull down a tarball instead of the entire git history
```suggestion
  src = fetchFromGitHub {
    owner = "TileDB-Inc";
    repo = pname;
    rev = version;
    sha256 = "15i8rc2w3pnjz6chraf8nznk8p4mpgi4nx88v9jrg2s3hh092drb";
```
