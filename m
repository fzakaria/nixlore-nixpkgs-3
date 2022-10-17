From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] crystal: change all crystal programs to use buildCrystalPackage and update pkgs
Date: Mon, 17 Oct 2022 13:03:09 +0000
Message-ID: <83054.rc997033579@nixpkgs.nixlore.dev>
In-Reply-To: <83054.patch.1e3bae6c4158@nixpkgs.nixlore.dev>
References: <83054@nixpkgs.nixlore.dev> <83054.patch.1e3bae6c4158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83054#discussion_r997033579
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/icr/default.nix b/pkgs/development/tools/icr/default.nix
> @@ -1,28 +1,30 @@
> [...]
> +  # tests are failing due to our sandbox
> +  doCheck = false;
>  
> -  doCheck = true;
> -  checkTarget = "test";
> +  postFixup = ''
> +    wrapProgram $out/bin/icr \
> +      --prefix PATH : ${lib.makeBinPath [ crystal shards makeWrapper which ]}

the makeWrapper here looks like a mistake so i'll remove it
