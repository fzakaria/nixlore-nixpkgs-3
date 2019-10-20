From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: grpcio: 1.23.0 -> 1.24.2
Date: Sun, 20 Oct 2019 23:11:33 +0000
Message-ID: <71371.rc336803696@nixpkgs.nixlore.dev>
In-Reply-To: <71371.patch.e90d7e7a6236@nixpkgs.nixlore.dev>
References: <71371@nixpkgs.nixlore.dev> <71371.patch.e90d7e7a6236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71371#discussion_r336803696
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -1,13 +1,12 @@
> [...]
>  stdenv.mkDerivation rec {
> -  version = "1.23.0"; # N.B: if you change this, change pythonPackages.grpcio and pythonPackages.grpcio-tools to a matching version too
> +  version = "1.24.2"; # N.B: if you change this, change pythonPackages.grpcio and pythonPackages.grpcio-tools to a matching version too
>    pname = "grpc";
> -  src = fetchFromGitHub {
> -    owner = "grpc";
> -    repo = "grpc";
> +  src = fetchgit {

please use fetchFromGitHub, as this will download a minimal tar.gz as opposed to checking out the entire git history
```suggestion
  src = fetchFromGitHub {
```
