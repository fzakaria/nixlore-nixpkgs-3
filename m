From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 11 Dec 2019 23:59:43 +0000
Message-ID: <75054.rc356898867@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc356859616@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc356859616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r356898867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    make qt/dg_rc.py
> +    make pyc
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make PREFIX=$out install --assume-old=all --assume-old=pyc

Is that really necessary? I would not expect scripts in `$out/share` to be executed directly. But if it is necessary, you can add it to `postInstall` and add a comment explaining how is it getting executed.
