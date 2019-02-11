From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New package for `yubikey-manager-qt`
Date: Mon, 11 Feb 2019 23:00:48 +0000
Message-ID: <55587.rc255730351@nixpkgs.nixlore.dev>
In-Reply-To: <55587.patch.703e8763d5d0@nixpkgs.nixlore.dev>
References: <55587@nixpkgs.nixlore.dev> <55587.patch.703e8763d5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55587#discussion_r255730351
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "yubikey-manager-qt";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://developers.yubico.com/yubikey-manager-qt/Releases/yubikey-manager-qt-${version}.tar.gz";

Just ${name}.tar.gz?
