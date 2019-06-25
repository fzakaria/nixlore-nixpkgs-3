From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Tue, 25 Jun 2019 02:27:36 +0000
Message-ID: <63690.rc296983926@nixpkgs.nixlore.dev>
In-Reply-To: <63690.rc296757124@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.rc296757124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296983926
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ];
> +
> +  patchPhase = ''
> +    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh  \) ); do
> +      substituteInPlace "$file" --replace "/bin/bash" "${stdenv.shell}"
> +    done
> +
> +    # Distro and version targets attempt to use lsb_release which is broken

Turned into patch files.
