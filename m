From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Thu, 12 Mar 2020 21:34:30 +0000
Message-ID: <77383.rc391910220@nixpkgs.nixlore.dev>
In-Reply-To: <77383.patch.73f03b6e0d80@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev> <77383.patch.73f03b6e0d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#discussion_r391910220
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/online/default.nix b/pkgs/applications/office/libreoffice/online/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libpng poco cppunit pam openssl pcre
> +  ];
> +
> +  passthru = {
> +    libreoffice = libreoffice-core;

Probably have to add `libreoffice-core` to `propagatedBuildInputs`? I don't see it in `nix-store -qR /nix/store/xyz-libreofficeonline` and `ldd loolwsd` doesn't show it either.
