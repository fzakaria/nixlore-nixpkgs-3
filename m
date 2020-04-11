From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtemu: init at 2.1
Date: Sat, 11 Apr 2020 16:14:16 +0000
Message-ID: <84941.rc407081376@nixpkgs.nixlore.dev>
In-Reply-To: <84941.patch.a4b7440f414b@nixpkgs.nixlore.dev>
References: <84941@nixpkgs.nixlore.dev> <84941.patch.a4b7440f414b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84941#discussion_r407081376
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qtemu/default.nix b/pkgs/applications/virtualization/qtemu/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D -t $out/share/applications qtemu.desktop
> +    install -D -t $out/share/pixmaps qtemu.png
> +    install -D -t $out/bin qtemu
> +    runHook postInstall
> +  '';

Doesn't take the build-system care of the install?
