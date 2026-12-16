From: "NotHr" <NotHr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 17:11:29 +0000
Message-ID: <598685.rc4950001095@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4949420288@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4949420288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4950001095
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216171129.iK8e_Ru5BRFTs0SBx2eQcjKmXZ4LeBHBXTJIDLQz6WA@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.installMethod=nix"
> +  ];
> +
> +  doInstallCheck = true;

its already default in buildGoModule (doCheck = args.doCheck or (!buildTestBinaries)), and tests run now since subPackages is removed
