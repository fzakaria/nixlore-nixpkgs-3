From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efitools: init at 1.9.2
Date: Tue, 22 Jan 2019 15:03:40 +0000
Message-ID: <54471.rc249816679@nixpkgs.nixlore.dev>
In-Reply-To: <54471.patch.2707a6d4811d@nixpkgs.nixlore.dev>
References: <54471@nixpkgs.nixlore.dev> <54471.patch.2707a6d4811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54471#discussion_r249816679
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/efitools/default.nix b/pkgs/tools/security/efitools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [
> +    gnu-efi
> +    openssl
> +    sbsigntool
> +    perl
> +    perlPackages.FileSlurp
> +    help2man

help2man and probably perl should be `nativeBuildInputs`
