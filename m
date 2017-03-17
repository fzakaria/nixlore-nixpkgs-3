From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marathonctl: init at 2017-03-06
Date: Fri, 17 Mar 2017 22:05:31 +0000
Message-ID: <23995.rc106754442@nixpkgs.nixlore.dev>
In-Reply-To: <23995.patch.f97a8216dac3@nixpkgs.nixlore.dev>
References: <23995@nixpkgs.nixlore.dev> <23995.patch.f97a8216dac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23995#discussion_r106754442
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/marathonctl/default.nix b/pkgs/tools/virtualization/marathonctl/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "marathonctl-${version}";

The name should be `marathonctl-unstable-${version}` since it is built from a checkout that isn't formally released.
