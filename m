From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msbuild: init at 16.3
Date: Wed, 07 Aug 2019 12:26:40 +0000
Message-ID: <66134.rc311523960@nixpkgs.nixlore.dev>
In-Reply-To: <66134.rc311520124@nixpkgs.nixlore.dev>
References: <66134@nixpkgs.nixlore.dev> <66134.rc311520124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66134#discussion_r311523960
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/msbuild/nuget.nix b/pkgs/development/tools/build-managers/msbuild/nuget.nix
> @@ -0,0 +1,1130 @@
> +{ fetchurl }: let
> +
> +  fetchNuGet = { url, name, version, sha256 }: fetchurl {
> +    inherit name url sha256;
> +  };
> +
> +in [
> +(fetchNuGet {

Yes, I adapted what https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/nosql/eventstore does.
