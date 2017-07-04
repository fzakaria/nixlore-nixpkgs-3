From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maxx: init at 1.1.0
Date: Tue, 04 Jul 2017 10:11:41 +0000
Message-ID: <27096.rc125438298@nixpkgs.nixlore.dev>
In-Reply-To: <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
References: <27096@nixpkgs.nixlore.dev> <27096.patch.15ae2cbeea34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27096#discussion_r125438298
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      url = "http://maxxinteractive.com/downloads/${version}/FEDORA/MaXX-${version}-x86_64.tar.gz";
> +      sha256 = "134z7hinh01w43m6xiqgh939w5w79860g4kzsd911rfcl3z353av";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    while IFS= read -r -d $'\0' i; do
> +      if ! isELF "$i"; then continue; fi

Please just indent the if block, remove the ! and continue.
