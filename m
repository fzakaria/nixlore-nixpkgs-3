From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add NetworkManager-sstp
Date: Sat, 02 Jun 2018 11:42:15 +0000
Message-ID: <28616.rc192557672@nixpkgs.nixlore.dev>
In-Reply-To: <28616.rc192557649@nixpkgs.nixlore.dev>
References: <28616@nixpkgs.nixlore.dev> <28616.rc192557649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28616#discussion_r192557672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/sstp.nix b/pkgs/tools/networking/network-manager/sstp.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ intltool pkgconfig ];
> +
> +  postPatch = ''
> +    sed -i -e 's%"\(/usr/sbin\|/usr/pkg/sbin\|/usr/local/sbin\)/[^"]*",%%g' ./src/nm-sstp-service.c
> +
> +    substituteInPlace ./src/nm-sstp-service.c \
> +      --replace /sbin/sstp-client ${sstp-client}/bin/sstp-client \

Also, using a patch with `substituteAll` would be better, as it prevents trivial errors like this one.
