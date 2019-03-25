From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Mon, 25 Mar 2019 08:33:49 +0000
Message-ID: <57033.rc268529534@nixpkgs.nixlore.dev>
In-Reply-To: <57033.rc268520692@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.rc268520692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r268529534
X-GitHub-Login: Shou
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

It's leftover from debugging, it just prints the environment. I've removed it now.
