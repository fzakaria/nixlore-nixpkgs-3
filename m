From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: init at 0.9.0
Date: Mon, 06 May 2019 13:18:21 +0000
Message-ID: <58232.rc281180498@nixpkgs.nixlore.dev>
In-Reply-To: <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev> <58232.patch.0ed49bb48e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232#discussion_r281180498
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/jadx-bin/default.nix b/pkgs/tools/security/jadx-bin/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    homepage    = "https://github.com/skylot/jadx";
> +    license     = licenses.asl20;
> +    platforms   = platforms.unix;
> +    maintainers = [ maintainers.artemist ];
> +  };
> +
> +  src = fetchurl {
> +    url    = "https://github.com/skylot/jadx/archive/v${version}/jadx-${version}.zip";

This url doesn't work for me, it downloads the sources archive instead. I had to change it to `https://github.com/skylot/jadx/releases/download/v${version}/jadx-${version}.zip` which downloads the binary archive and matches the hash.

I've noticed with nix that if you change the url but not the hash it will continue to use the previous source associated with that hash (issue #969). This would explain why it can build successfully for you with that url.
