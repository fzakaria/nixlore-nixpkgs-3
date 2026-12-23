From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:38:59 +0000
Message-ID: <595228.rc5031920007@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031920007
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    patchelf --add-rpath "$out/lib" "$out"/bin/*dsprpcd "$out"/lib/fastrpc_test/*.so
> +  '';
> +
> +  doInstallCheck = true;
> +
> +  passthru = {
> +    tests.nixos = nixosTests.fastrpc;
> +    tests.consumer =

at least this test is more useful, agree (this thread can be closed, its just a comment)
