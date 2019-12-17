From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-runtime{,_2}: init at 3 and 2.2.7
Date: Tue, 17 Dec 2019 03:12:40 +0000
Message-ID: <69382.rc358578340@nixpkgs.nixlore.dev>
In-Reply-To: <69382.patch.b5ada772b07a@nixpkgs.nixlore.dev>
References: <69382@nixpkgs.nixlore.dev> <69382.patch.b5ada772b07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69382#discussion_r358578340
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dotnet/runtime/2.nix b/pkgs/development/tools/dotnet/runtime/2.nix
> @@ -0,0 +1,53 @@
> [...]
> +, libunwind
> +, lttng-ust
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dotnet-runtime";
> +  version = "2.2.7";

Can this be `2.1`? because IIUC `2.1` is a TLS release, and `2.2` is going to reach EOL in December 23, 2019 https://dotnet.microsoft.com/download/dotnet-core. Besides that, LGTM
