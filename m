From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fparser: init at 4.5.1
Date: Tue, 07 Apr 2020 19:24:39 +0000
Message-ID: <84654.rc405056572@nixpkgs.nixlore.dev>
In-Reply-To: <84654.rc405054206@nixpkgs.nixlore.dev>
References: <84654@nixpkgs.nixlore.dev> <84654.rc405054206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84654#discussion_r405056572
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fparser/default.nix b/pkgs/applications/science/electronics/fparser/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fparser";
> +  version = "4.5.1";

Should probably be `2015-09-25` since that's the date of the revision you're pinning to. I don't know if it needs an `unstable-` prefix -- @jonringer?
