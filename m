From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme.sh: init at 2.7.8
Date: Thu, 12 Apr 2018 20:22:33 +0000
Message-ID: <38856.rc181210236@nixpkgs.nixlore.dev>
In-Reply-To: <38856.rc181205463@nixpkgs.nixlore.dev>
References: <38856@nixpkgs.nixlore.dev> <38856.rc181205463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38856#discussion_r181210236
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''
> +    mkdir -p $out $out/bin $out/lib
> +    cp -R $src/* $_
> +    ln -s $out/lib/acme.sh $out/bin

I didn't mean to link from src. The other files are needed and `acme.sh` needs to be in the same dir (it uses realpath on itself to find the helper libs). I can move it to share.
