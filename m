From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 10:06:17 +0000
Message-ID: <86174.rc416491377@nixpkgs.nixlore.dev>
In-Reply-To: <86174.patch.1b1fb1bf2c42@nixpkgs.nixlore.dev>
References: <86174@nixpkgs.nixlore.dev> <86174.patch.1b1fb1bf2c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174#discussion_r416491377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchgit }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kvmtool";
> +  version = "0.20200424";
> +
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/linux/kernel/git/will/${pname}.git";

Use `https` here for better security and proxy support.
