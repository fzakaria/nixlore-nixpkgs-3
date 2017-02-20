From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 20 Feb 2017 21:52:19 +0000
Message-ID: <17106.rc102098029@nixpkgs.nixlore.dev>
In-Reply-To: <17106.patch.44a4844744d8@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.patch.44a4844744d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r102098029
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/default.nix b/pkgs/servers/openafs/default.nix
> @@ -48,7 +55,7 @@ stdenv.mkDerivation rec {
>      maintainers = [ maintainers.z77z ];
>      broken =
>        (builtins.compareVersions kernel.version  "3.18" == -1) ||

If you care to, these raw calls to `compareVersions` have more readable wrappers in `versionAtLeast` & `versionOlder` and friends (see lib/strings.nix).
