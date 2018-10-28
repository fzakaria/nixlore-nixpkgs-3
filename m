From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafix: init at 0.9.0
Date: Sun, 28 Oct 2018 09:11:52 +0000
Message-ID: <49056.rc228740492@nixpkgs.nixlore.dev>
In-Reply-To: <49056.rc228740364@nixpkgs.nixlore.dev>
References: <49056@nixpkgs.nixlore.dev> <49056.rc228740364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49056#discussion_r228740492
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scalafix/default.nix b/pkgs/development/tools/scalafix/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/${baseName} --version | grep -q "${version}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Refactoring and linting tool for Scala";
> +    homepage = https://scalacenter.github.io/scalafix/;
> +    license = licenses.asl20;

Yes you're completely right.
