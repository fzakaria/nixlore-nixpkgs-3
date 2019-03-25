From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 08:04:05 +0000
Message-ID: <57033.rc268520692@nixpkgs.nixlore.dev>
In-Reply-To: <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268520692
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  makeWrapperArgs = [
> +      ''--prefix PYTHONPATH : "$out/lib:$PYTHONPATH"''
> +      ''--prefix PATH : "${lib.makeSearchPathOutput "" "bin" packages}"''
> +  ];
> +
> +  installPhase = ''
> +    env

What's that meant to do?
