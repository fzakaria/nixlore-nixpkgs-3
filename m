From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make darwin builds reproducable
Date: Tue, 14 Jan 2020 10:54:45 +0000
Message-ID: <77632.rc366272729@nixpkgs.nixlore.dev>
In-Reply-To: <77632.patch.6567823996e2@nixpkgs.nixlore.dev>
References: <77632@nixpkgs.nixlore.dev> <77632.patch.6567823996e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77632#discussion_r366272729
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk/default.nix b/pkgs/os-specific/darwin/apple-sdk/default.nix
> @@ -1,10 +1,15 @@
>  { stdenv, fetchurl, xar, cpio, pkgs, python, pbzx, lib }:
>  
> +let version = "10.12"; in
> +
> +# Ensure appleSdkVersion is up to date.
> +assert stdenv.isDarwin -> stdenv.appleSdkVersion == version;

Why don't we just use `stdenv.appleSdkVersion`?
