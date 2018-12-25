From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move some gnome libs to toplevel
Date: Tue, 25 Dec 2018 23:38:38 +0000
Message-ID: <52879.rc243926758@nixpkgs.nixlore.dev>
In-Reply-To: <52879.patch.634eaf80b22e@nixpkgs.nixlore.dev>
References: <52879@nixpkgs.nixlore.dev> <52879.patch.634eaf80b22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52879#discussion_r243926758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folks/default.nix b/pkgs/development/libraries/folks/default.nix
> @@ -33,19 +32,14 @@ in stdenv.mkDerivation rec {
>  
>    passthru = {
>      updateScript = gnome3.updateScript {
> -      packageName = "folks";
> -      attrPath = "gnome3.folks";
> -      versionPolicy = "none";
> +      packageName = pname;

We should keep the version policy (we are using what seems to be unstable versions according to GNOME versioning).
