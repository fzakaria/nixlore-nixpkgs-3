From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains-ng: init at 4.14
Date: Fri, 30 Aug 2019 06:41:27 +0000
Message-ID: <67688.rc319374506@nixpkgs.nixlore.dev>
In-Reply-To: <67688.rc319170410@nixpkgs.nixlore.dev>
References: <67688@nixpkgs.nixlore.dev> <67688.rc319170410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67688#discussion_r319374506
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/proxychains-ng/default.nix b/pkgs/tools/networking/proxychains-ng/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = proxychains-ng-src-4-14;
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rofl0r/proxychains-ng;
> +    changelog = "https://github.com/rofl0r/proxychains-ng/tree/v${version}";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux ++ freebsd ++ netbsd ++ openbsd ++ darwin;

Makes sense, thanks.
