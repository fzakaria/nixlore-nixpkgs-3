From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtemu: init at 2.1
Date: Sat, 11 Apr 2020 19:32:24 +0000
Message-ID: <84941.rc407101949@nixpkgs.nixlore.dev>
In-Reply-To: <84941.rc407081376@nixpkgs.nixlore.dev>
References: <84941@nixpkgs.nixlore.dev> <84941.rc407081376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84941#discussion_r407101949
X-GitHub-Login: romildo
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

No, the upstream build-system lacks an install method.
