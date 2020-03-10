From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankisyncd, nixos/ankisyncd: init at 2.1.0
Date: Tue, 10 Mar 2020 19:38:40 +0000
Message-ID: <82185.rc390564575@nixpkgs.nixlore.dev>
In-Reply-To: <82185.rc389985139@nixpkgs.nixlore.dev>
References: <82185@nixpkgs.nixlore.dev> <82185.rc389985139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82185#discussion_r390564575
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp -r ankisyncd utils ankisyncd.conf $out/${python3.sitePackages}
> +    mkdir $out/share
> +    cp ankisyncctl.py $out/share/
> +
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = with python3; ''

Thanks, I'm new to Nix & NixOS so happy to have some tips on code style!
