From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lobster: init
Date: Thu, 11 Apr 2019 06:38:10 +0000
Message-ID: <59128.rc274276271@nixpkgs.nixlore.dev>
In-Reply-To: <59128.rc273912189@nixpkgs.nixlore.dev>
References: <59128@nixpkgs.nixlore.dev> <59128.rc273912189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59128#discussion_r274276271
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lobster/default.nix b/pkgs/development/interpreters/lobster/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    install -d $out/share/lobster
> +    for i in data docs modules samples shaders tests
> +    do
> +      cp -R $src/lobster/$i $out/share/lobster
> +    done
> +  '';
> +  enableParallelBuilding = true;
> +  meta = {

It's above to put `optionals` in scope.
