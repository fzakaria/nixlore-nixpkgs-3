From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:14:04 +0000
Message-ID: <54000.rc250374430@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.3f8973139471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250374430
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/create_ap/default.nix b/pkgs/tools/networking/create_ap/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  iptables coreutils which flock gnugrep gnused gawk ]
> +  ++ optional useHaveged        haveged
> +  ++ optional useNetworkManager networkmanager
> +  ++ optional useWirelessTools  wirelesstools);
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "create_ap-${version}";

`name = "${pname}-${version}";`
