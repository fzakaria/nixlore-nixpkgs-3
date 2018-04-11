From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move FDK codec to optional choice
Date: Wed, 11 Apr 2018 20:52:43 +0000
Message-ID: <38809.rc180894523@nixpkgs.nixlore.dev>
In-Reply-To: <38809.patch.bd7fef8e9543@nixpkgs.nixlore.dev>
References: <38809@nixpkgs.nixlore.dev> <38809.patch.bd7fef8e9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38809#discussion_r180894523
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -75,7 +75,6 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--disable-df-fetch"
>      "--disable-df-verify"
> -    "--enable-fdk-aac"

Could you make this optional like `useGtk` below, so that users could still enable it easily?
