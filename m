From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 19:40:08 +0000
Message-ID: <85396.rc409803673@nixpkgs.nixlore.dev>
In-Reply-To: <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev> <85396.patch.46ad12eb72d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#discussion_r409803673
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/upwork/default.nix b/pkgs/applications/misc/upwork/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pango, systemd, libXScrnSaver, libcxx, libpulseaudio }:
> +
> +stdenv.mkDerivation rec {
> +  name = "upwork-${version}";
> +  version = "5.3.3-883";
> +
> +  src = fetchurl {
> +    url = https://updates-desktopapp.upwork.com/binaries/v5_3_3_883_1f817bc1fefd44e7/upwork_5.3.3.883_amd64.deb;

Wrap the url in quotes (as per RFC45)
