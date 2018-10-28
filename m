From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Sun, 28 Oct 2018 20:41:39 +0000
Message-ID: <49347.rc228764255@nixpkgs.nixlore.dev>
In-Reply-To: <49347.rc228763399@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev> <49347.rc228763399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#discussion_r228764255
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/easysnap/default.nix b/pkgs/tools/backup/easysnap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -n easysnap* $out/bin/
> +
> +    for i in $out/bin/*; do
> +      substituteInPlace $i \

it's fine for me.
