From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] displaylink: changed systemd start to not block
Date: Sat, 08 Dec 2018 23:45:03 +0000
Message-ID: <51760.rc240019809@nixpkgs.nixlore.dev>
In-Reply-To: <51760.patch.879ac57f2896@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev> <51760.patch.879ac57f2896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760#discussion_r240019809
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
> @@ -44,6 +44,7 @@ in stdenv.mkDerivation rec {
>        main systemd "$out/lib/udev/rules.d/99-displaylink.rules" "$out/lib/udev/displaylink.sh"
>      )
>      sed -i '2iPATH=${systemd}/bin:$PATH' $out/lib/udev/displaylink.sh
> +    sed -i 's,systemctl start,systemctl start --no-block,g' $out/lib/udev/displaylink.sh

Can you replace both `sed` commands by a proper patch that, uses substituteAll for the dynamic parts? https://github.com/NixOS/nixpkgs/blob/c19083961d4bb271d9aa63d61f855683137bba4b/pkgs/development/python-modules/pyocr/default.nix#L21
