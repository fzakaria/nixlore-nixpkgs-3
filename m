From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osquery: 2.5.2 -> 3.2.2
Date: Mon, 23 Apr 2018 13:11:09 +0000
Message-ID: <39336.rc183388277@nixpkgs.nixlore.dev>
In-Reply-To: <39336.patch.3cd2707e370e@nixpkgs.nixlore.dev>
References: <39336@nixpkgs.nixlore.dev> <39336.patch.3cd2707e370e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39336#discussion_r183388277
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -1,59 +1,68 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "osquery-${version}";
> -  version = "2.5.2";
> +  version = "3.2.2";
>  
>    # this is what `osquery --help` will show as the version.
>    OSQUERY_BUILD_VERSION = version;
> +  OSQUERY_PLATFORM = "nixos;${builtins.readFile "${builtins.toString path}/.version"}";

`toString` is available at top-level scope, so you can remove the `builtins.` here.
