From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] WIP: Windows cross compilation via LLVM
Date: Thu, 31 Oct 2019 14:56:17 +0000
Message-ID: <72366.rc341186201@nixpkgs.nixlore.dev>
In-Reply-To: <72366.rc341181968@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev> <72366.rc341181968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366#discussion_r341186201
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/sdks/default.nix b/pkgs/os-specific/windows/sdks/default.nix
> @@ -0,0 +1,264 @@
> +{ stdenvNoCC, fetchurl, lib, config, msitools, unzip, static ? false }:
> +
> +#if !(config.microsoftVisualStudioLicenseAccepted or false)
> +if false

Temporary while I get things to work. We should add another line of defense beyond things being broken and not part of the default jobs so @GrahamcOfBorg doesn't do anything with those.
